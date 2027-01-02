import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';

void main() {
  test('persists and updates an auction kitty configuration', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = KittyRepository(database);
    final createdAt = DateTime(2026, 12, 1);
    final kitty = KittyRecord(
      id: 'auction-1',
      name: 'December kitty',
      mode: KittyMode.auction,
      installmentPaise: 250000,
      cycleCount: 12,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime(2027, 1, 1),
      graceDays: 3,
      createdAt: createdAt,
      commissionBasisPoints: 250,
      dividendBasis: DividendBasis.members,
      dividendDisposition: DividendDisposition.nextInstallment,
    );

    await repository.save(kitty);
    final stored = await repository.findById(kitty.id);

    expect(stored?.name, 'December kitty');
    expect(stored?.installmentPaise, 250000);
    expect(stored?.commissionBasisPoints, 250);
    expect(stored?.dividendBasis, DividendBasis.members);
    expect(stored?.dividendDisposition, DividendDisposition.nextInstallment);
    expect((await repository.getAll()).single.id, kitty.id);

    await repository.save(
      KittyRecord(
        id: kitty.id,
        name: 'Updated kitty',
        mode: kitty.mode,
        installmentPaise: kitty.installmentPaise,
        cycleCount: kitty.cycleCount,
        frequency: kitty.frequency,
        firstDueDate: kitty.firstDueDate,
        graceDays: kitty.graceDays,
        createdAt: kitty.createdAt,
        commissionBasisPoints: kitty.commissionBasisPoints,
        dividendBasis: kitty.dividendBasis,
        dividendDisposition: kitty.dividendDisposition,
      ),
    );
    expect((await repository.findById(kitty.id))?.name, 'Updated kitty');
  });

  test('rejects invalid kitty settings without writing a row', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = KittyRepository(database);
    final invalid = KittyRecord(
      id: 'invalid',
      name: '',
      mode: KittyMode.luckyDraw,
      installmentPaise: 0,
      cycleCount: 0,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime(2027, 1, 1),
      graceDays: 0,
      createdAt: DateTime(2026, 12, 1),
    );

    await expectLater(repository.save(invalid), throwsArgumentError);
    expect(await repository.getAll(), isEmpty);
  });

  test('requires auction and retail mode-specific configuration', () {
    final base = KittyRecord(
      id: 'incomplete',
      name: 'Incomplete',
      mode: KittyMode.auction,
      installmentPaise: 10000,
      cycleCount: 12,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime(2027, 1, 1),
      graceDays: 0,
      createdAt: DateTime(2026, 12, 1),
    );

    expect(base.validate(), contains('dividend basis and disposition'));
  });

  test('protects grace and fee terms after installment dues exist', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = KittyRepository(database);
    final kitty = KittyRecord(
      id: 'kitty',
      name: 'Group',
      mode: KittyMode.luckyDraw,
      installmentPaise: 10000,
      cycleCount: 2,
      frequency: CycleFrequency.monthly,
      firstDueDate: DateTime(2026, 1, 1),
      graceDays: 0,
      createdAt: DateTime(2025, 12, 1),
    );
    await repository.save(kitty);
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member',
        name: 'Asha',
        createdAt: DateTime(2025, 12, 1),
      ),
    );
    await EnrollmentRepository(database).createSlot(
      kittyId: kitty.id,
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );

    await expectLater(
      repository.save(
        KittyRecord(
          id: kitty.id,
          name: kitty.name,
          mode: kitty.mode,
          installmentPaise: kitty.installmentPaise,
          cycleCount: kitty.cycleCount,
          frequency: kitty.frequency,
          firstDueDate: kitty.firstDueDate,
          graceDays: 2,
          createdAt: kitty.createdAt,
          lateFeeKind: 'fixed',
          lateFeePaise: 250,
        ),
      ),
      throwsStateError,
    );
    expect((await repository.findById(kitty.id))?.graceDays, 0);
  });

  test(
    'protects auction dividend terms after installment dues exist',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      final repository = KittyRepository(database);
      final kitty = KittyRecord(
        id: 'auction',
        name: 'Auction group',
        mode: KittyMode.auction,
        installmentPaise: 10000,
        cycleCount: 2,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2026, 1, 1),
        graceDays: 0,
        createdAt: DateTime(2025, 12, 1),
        commissionBasisPoints: 100,
        dividendBasis: DividendBasis.members,
        dividendDisposition: DividendDisposition.nextInstallment,
      );
      await repository.save(kitty);
      await MemberRepository(database).save(
        MemberRecord(
          id: 'member',
          name: 'Asha',
          createdAt: DateTime(2025, 12, 1),
        ),
      );
      await EnrollmentRepository(database).createSlot(
        kittyId: kitty.id,
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
        ],
      );

      await expectLater(
        repository.save(
          KittyRecord(
            id: kitty.id,
            name: kitty.name,
            mode: kitty.mode,
            installmentPaise: kitty.installmentPaise,
            cycleCount: kitty.cycleCount,
            frequency: kitty.frequency,
            firstDueDate: kitty.firstDueDate,
            graceDays: kitty.graceDays,
            createdAt: kitty.createdAt,
            commissionBasisPoints: kitty.commissionBasisPoints,
            dividendBasis: DividendBasis.slots,
            dividendDisposition: kitty.dividendDisposition,
          ),
        ),
        throwsStateError,
      );
      expect(
        (await repository.findById(kitty.id))?.dividendBasis,
        DividendBasis.members,
      );
    },
  );

  test('corrects one cycle due amount and due date with audit', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = KittyRepository(database);
    await repository.save(
      KittyRecord(
        id: 'kitty-cycle',
        name: 'Cycle kitty',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 2,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2026, 1, 1),
        graceDays: 0,
        createdAt: DateTime(2025, 12, 1),
      ),
    );
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member-cycle',
        name: 'Cycle Member',
        createdAt: DateTime(2025, 12, 1),
      ),
    );
    await EnrollmentRepository(database).createSlot(
      kittyId: 'kitty-cycle',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member-cycle', shareBasisPoints: 10000),
      ],
    );
    final cycle = (await repository.getCycles('kitty-cycle')).first;
    await repository.correctCycle(
      cycleId: cycle.id,
      amountPaise: 12000,
      dueAt: DateTime(2026, 1, 5),
      reason: 'Wrong entered cycle amount',
    );
    final correctedDue = await (database.select(
      database.installmentDues,
    )..where((row) => row.cycleId.equals(cycle.id))).getSingle();
    expect(correctedDue.amountPaise, 12000);
    final audit = await (database.select(
      database.auditEntries,
    )..where((entry) => entry.entityType.equals('cycle'))).get();
    expect(audit.single.action, 'cycle_corrected');
  });
}
