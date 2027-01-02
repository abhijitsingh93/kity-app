import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/main.dart';

void main() {
  test(
    'records partial payments and an advance against its selected future due',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database).save(_kitty());
      await MemberRepository(database).save(_member());
      await EnrollmentRepository(database).createSlot(
        kittyId: 'kitty',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
        ],
      );
      final repository = PaymentRepository(database);
      final dues = await repository.getDues();
      expect(dues, hasLength(3));

      await repository.recordPayment(
        dueId: dues[0].due.id,
        amountPaise: 3500,
        paidAt: DateTime(2026, 1, 2),
        mode: PaymentMode.upi,
        reference: '  UPI-123  ',
      );
      await repository.recordPayment(
        dueId: dues[1].due.id,
        amountPaise: 10000,
        paidAt: DateTime(2026, 1, 2),
        mode: PaymentMode.cheque,
      );

      final refreshedDues = await repository.getDues();
      expect(refreshedDues[0].amountPaidPaise, 3500);
      expect(refreshedDues[0].outstandingPaise, 6500);
      expect(refreshedDues[1].amountPaidPaise, 10000);
      final payments = await database.select(database.payments).get();
      expect(payments.map((payment) => payment.paymentMode), ['upi', 'cheque']);
      expect(payments.first.reference, 'UPI-123');
      expect(payments.last.dueId, dues[1].due.id);
    },
  );

  test(
    'rejects payments that exceed a due without changing the ledger',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database).save(_kitty());
      await MemberRepository(database).save(_member());
      await EnrollmentRepository(database).createSlot(
        kittyId: 'kitty',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
        ],
      );
      final repository = PaymentRepository(database);
      final due = (await repository.getDues(asOf: DateTime(2026, 1, 2))).first;

      await expectLater(
        repository.recordPayment(
          dueId: due.due.id,
          amountPaise: due.due.amountPaise + 1,
          paidAt: DateTime(2026, 1, 2),
          mode: PaymentMode.cash,
        ),
        throwsArgumentError,
      );
      expect(await database.select(database.payments).get(), isEmpty);
    },
  );

  test(
    'applies late fees after the grace boundary and derives due status',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database)
          .save(_kitty(graceDays: 2, lateFeeKind: 'fixed', lateFeePaise: 250));
      await MemberRepository(database).save(_member());
      await EnrollmentRepository(database).createSlot(
        kittyId: 'kitty',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
        ],
      );
      final repository = PaymentRepository(database);
      final due = (await repository.getDues(asOf: DateTime(2026, 1, 2))).first;
      await repository.recordPayment(
        dueId: due.due.id,
        amountPaise: 1000,
        paidAt: DateTime(2026, 1, 2),
        mode: PaymentMode.cash,
      );

      final onGraceBoundary = (await repository.getDues(
        asOf: DateTime(2026, 1, 3),
      )).first;
      expect(onGraceBoundary.status, DueStatus.partial);
      expect(onGraceBoundary.due.penaltyPaise, 0);

      final afterGrace = (await repository.getDues(asOf: DateTime(2026, 1, 4)))
          .first;
      expect(afterGrace.status, DueStatus.overdue);
      expect(afterGrace.due.penaltyPaise, 250);
      final storedDue = await (database.select(
        database.installmentDues,
      )..where((row) => row.id.equals(due.due.id))).getSingle();
      expect(storedDue.penaltyPaise, 250);
    },
  );

  test('calculates percentage late fees in integer paise', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(
      _kitty(graceDays: 0, lateFeeKind: 'percentage', lateFeeBasisPoints: 1250),
    );
    await MemberRepository(database).save(_member());
    await EnrollmentRepository(database).createSlot(
      kittyId: 'kitty',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );

    final due = (await PaymentRepository(
      database,
    ).getDues(asOf: DateTime(2026, 1, 2))).first;
    expect(due.due.penaltyPaise, 1250);
    expect(due.status, DueStatus.overdue);
  });

  test(
    'read-only kitty/member due query does not persist penalty updates',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database)
          .save(_kitty(lateFeeKind: 'fixed', lateFeePaise: 250));
      await KittyRepository(database).save(_kitty(id: 'other-kitty'));
      final members = MemberRepository(database);
      await members.save(_member(id: 'member-a'));
      await members.save(_member(id: 'member-b'));
      final enrollments = EnrollmentRepository(database);
      for (final entry in [('member-a', 1), ('member-b', 2)]) {
        await enrollments.createSlot(
          kittyId: 'kitty',
          slotNumber: entry.$2,
          holders: [
            SlotHolderInput(memberId: entry.$1, shareBasisPoints: 10000),
          ],
        );
      }
      await enrollments.createSlot(
        kittyId: 'other-kitty',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
        ],
      );

      final repository = PaymentRepository(database);
      final dues = await repository.getDues(
        kittyId: 'kitty',
        memberId: 'member-a',
        asOf: DateTime(2026, 1, 4),
        refreshPenalties: false,
      );

      expect(dues, hasLength(3));
      expect(dues.every((due) => due.memberName == 'Asha'), isTrue);
      final overdue = dues.singleWhere((due) => due.cycleNumber == 1);
      expect(overdue.status, DueStatus.overdue);
      expect(overdue.due.penaltyPaise, 250);
      final storedDue = await (database.select(
        database.installmentDues,
      )..where((row) => row.id.equals(overdue.due.id))).getSingle();
      expect(storedDue.penaltyPaise, 0);
    },
  );

  test(
    'does not charge on-time payments but retains a fee for late payment',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database)
          .save(_kitty(graceDays: 2, lateFeeKind: 'fixed', lateFeePaise: 250));
      await MemberRepository(database).save(_member());
      final enrollments = EnrollmentRepository(database);
      for (final slotNumber in [1, 2]) {
        await enrollments.createSlot(
          kittyId: 'kitty',
          slotNumber: slotNumber,
          holders: const [
            SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
          ],
        );
      }

      final repository = PaymentRepository(database);
      final dues = await repository.getDues(asOf: DateTime(2026, 1, 2));
      await repository.recordPayment(
        dueId: dues[0].due.id,
        amountPaise: 10000,
        paidAt: DateTime(2026, 1, 3),
        mode: PaymentMode.cash,
      );
      await repository.recordPayment(
        dueId: dues[1].due.id,
        amountPaise: 10000,
        paidAt: DateTime(2026, 1, 4),
        mode: PaymentMode.cash,
      );

      final evaluated = await repository.getDues(asOf: DateTime(2026, 1, 4));
      expect(evaluated[0].status, DueStatus.paid);
      expect(evaluated[0].due.penaltyPaise, 0);
      expect(evaluated[1].status, DueStatus.paid);
      expect(evaluated[1].due.penaltyPaise, 250);
    },
  );

  testWidgets('records a partial payment from the ledger screen', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(_kitty());
    await MemberRepository(database).save(_member());
    await EnrollmentRepository(database).createSlot(
      kittyId: 'kitty',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );
    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Ledger'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Record payment').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, '35');
    await tester.tap(find.text('Save payment'));
    await tester.pumpAndSettle();

    final payments = await database.select(database.payments).get();
    expect(payments, hasLength(1));
    expect(payments.single.amountPaise, 3500);
    expect(find.textContaining('Paid ₹35 of ₹100'), findsOneWidget);
  });

  testWidgets('filters ledger dues by status with one tap', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final now = DateTime.now();
    await KittyRepository(database).save(
      KittyRecord(
        id: 'overdue-kitty',
        name: 'Overdue group',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 1,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(now.year, now.month, now.day - 30),
        graceDays: 0,
        createdAt: now,
      ),
    );
    await MemberRepository(database).save(_member());
    await EnrollmentRepository(database).createSlot(
      kittyId: 'overdue-kitty',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );
    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Ledger'));
    await tester.pumpAndSettle();
    await tester.tap(_choiceChip('Overdue'));
    await tester.pumpAndSettle();
    expect(find.text('Overdue group · Cycle 1'), findsOneWidget);

    await tester.tap(_choiceChip('Paid'));
    await tester.pumpAndSettle();
    expect(find.text('No dues match this filter.'), findsOneWidget);
  });

  testWidgets(
    'ledger member filter lists unique members for the selected kitty',
    (tester) async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await KittyRepository(database)
          .save(_kitty(id: 'kitty-a', name: 'Kitty A', cycleCount: 1));
      await KittyRepository(database)
          .save(_kitty(id: 'kitty-b', name: 'Kitty B', cycleCount: 1));
      final members = MemberRepository(database);
      await members.save(_member(id: 'member-a', name: 'Asha'));
      await members.save(_member(id: 'member-b', name: 'Bela'));
      await members.save(_member(id: 'member-c', name: 'Unassigned'));
      final enrollments = EnrollmentRepository(database);
      await enrollments.createSlot(
        kittyId: 'kitty-a',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 5000),
          SlotHolderInput(memberId: 'member-b', shareBasisPoints: 5000),
        ],
      );
      await enrollments.createSlot(
        kittyId: 'kitty-a',
        slotNumber: 2,
        holders: const [
          SlotHolderInput(memberId: 'member-a', shareBasisPoints: 10000),
        ],
      );
      await enrollments.createSlot(
        kittyId: 'kitty-b',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-b', shareBasisPoints: 10000),
        ],
      );
      final payments = PaymentRepository(database);
      final paidDue = (await payments.getDues(
        kittyId: 'kitty-a',
        refreshPenalties: false,
      )).singleWhere((due) => due.memberName == 'Asha' && due.slotNumber == 2);
      await payments.recordPayment(
        dueId: paidDue.due.id,
        amountPaise: paidDue.outstandingPaise,
        paidAt: DateTime(2026, 12, 13),
        mode: PaymentMode.cash,
      );

      await tester.pumpWidget(KittyManagerApp(database: database));
      await tester.tap(find.text('Ledger'));
      await tester.pumpAndSettle();

      expect(find.text('All kitties'), findsOneWidget);
      expect(find.byKey(const ValueKey('ledger-member-filter')), findsNothing);
      final kittyFilter = find.byKey(const ValueKey('ledger-kitty-filter'));
      await tester.scrollUntilVisible(
        find.text('Kitty B · Cycle 1'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Kitty B · Cycle 1'), findsOneWidget);
      await tester.drag(find.byType(ListView).first, const Offset(0, 1000));
      await tester.pumpAndSettle();
      await tester.ensureVisible(kittyFilter);
      await tester.tap(kittyFilter);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kitty A').last);
      await tester.pumpAndSettle();
      expect(find.textContaining('Kitty A · Cycle 1'), findsWidgets);
      expect(find.text('Kitty B · Cycle 1'), findsNothing);

      await tester.tap(_choiceChip('Paid'));
      await tester.pumpAndSettle();
      expect(find.text('Asha · Slot 2'), findsOneWidget);
      expect(find.text('Kitty B · Cycle 1'), findsNothing);
      await tester.tap(_choiceChip('All'));
      await tester.pumpAndSettle();

      final memberFilter = find.byKey(const ValueKey('ledger-member-filter'));
      expect(memberFilter, findsOneWidget);
      expect(
        tester
            .widget<DropdownButtonFormField<String?>>(memberFilter)
            .initialValue,
        isNull,
      );
      await tester.tap(memberFilter);
      await tester.pumpAndSettle();
      expect(find.text('Asha'), findsOneWidget);
      expect(find.text('Bela'), findsOneWidget);
      expect(find.text('Unassigned'), findsNothing);
      await tester.tap(find.text('Asha').last);
      await tester.pumpAndSettle();
      expect(find.text('Asha · Slot 1'), findsOneWidget);
      expect(find.text('Bela · Slot 1'), findsNothing);
      expect(find.text('Kitty B · Cycle 1'), findsNothing);

      await tester.ensureVisible(kittyFilter);
      await tester.tap(kittyFilter);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kitty B').last);
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<DropdownButtonFormField<String?>>(memberFilter)
            .initialValue,
        isNull,
      );
      expect(find.text('Kitty B · Cycle 1'), findsOneWidget);
      expect(find.text('Kitty A · Cycle 1'), findsNothing);
      await tester.tap(memberFilter);
      await tester.pumpAndSettle();
      expect(find.text('Asha'), findsNothing);
      expect(find.text('Bela'), findsOneWidget);
      await tester.tap(find.text('All members').last);
      await tester.pumpAndSettle();

      await tester.tap(kittyFilter);
      await tester.pumpAndSettle();
      await tester.tap(find.text('All kitties').last);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('ledger-member-filter')), findsNothing);
      expect(
        tester
            .widget<DropdownButtonFormField<String?>>(
              find.byKey(const ValueKey('ledger-kitty-filter')),
            )
            .initialValue,
        isNull,
      );
      await tester.scrollUntilVisible(
        find.text('Kitty B · Cycle 1'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Kitty B · Cycle 1'), findsOneWidget);
    },
  );

  test('corrects and reverses a recorded payment with audit', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(_kitty());
    await MemberRepository(database).save(_member());
    await EnrollmentRepository(database).createSlot(
      kittyId: 'kitty',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );
    final repository = PaymentRepository(database);
    final due = (await repository.getDues(asOf: DateTime(2026, 1, 2))).first;
    final paymentId = await repository.recordPayment(
      dueId: due.due.id,
      amountPaise: 3000,
      paidAt: DateTime(2026, 1, 2),
      mode: PaymentMode.cash,
    );

    await repository.correctPayment(
      paymentId: paymentId,
      amountPaise: 4000,
      paidAt: DateTime(2026, 1, 3),
      mode: PaymentMode.upi,
      reason: 'Wrong collection amount',
      reference: 'UPI-CORRECTED',
    );
    final corrected = (await database.select(database.payments).get()).single;
    expect(corrected.amountPaise, 4000);
    expect(corrected.paymentMode, 'upi');
    expect(corrected.reference, 'UPI-CORRECTED');

    await repository.reversePayment(
      paymentId: paymentId,
      reason: 'Duplicate entry',
    );
    expect(await database.select(database.payments).get(), isEmpty);
    final audit = await (database.select(
      database.auditEntries,
    )..where((entry) => entry.entityType.equals('payment'))).get();
    expect(audit.map((entry) => entry.action), [
      'payment_corrected',
      'payment_reversed',
    ]);
  });
}

Finder _choiceChip(String prefix) {
  return find.byWidgetPredicate((widget) {
    if (widget is! ChoiceChip) return false;
    final label = widget.label;
    return label is Text && (label.data ?? '').startsWith(prefix);
  });
}

KittyRecord _kitty({
  String id = 'kitty',
  String? name,
  int cycleCount = 3,
  int graceDays = 0,
  String? lateFeeKind,
  int? lateFeePaise,
  int? lateFeeBasisPoints,
}) {
  return KittyRecord(
    id: id,
    name: name ?? 'Monthly group',
    mode: KittyMode.luckyDraw,
    installmentPaise: 10000,
    cycleCount: cycleCount,
    frequency: CycleFrequency.monthly,
    firstDueDate: DateTime(2026, 1, 1),
    graceDays: graceDays,
    createdAt: DateTime(2025, 12, 1),
    lateFeeKind: lateFeeKind,
    lateFeePaise: lateFeePaise,
    lateFeeBasisPoints: lateFeeBasisPoints,
  );
}

MemberRecord _member({String id = 'member', String name = 'Asha'}) {
  return MemberRecord(id: id, name: name, createdAt: DateTime(2025, 12, 1));
}
