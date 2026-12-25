import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/main.dart';

void main() {
  testWidgets('enrolls a member into a kitty slot', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(
      KittyRecord(
        id: 'kitty',
        name: 'Monthly group',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 2,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2026, 12, 1),
        graceDays: 0,
        createdAt: DateTime(2026, 11, 1),
      ),
    );
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member',
        name: 'Asha Singh',
        createdAt: DateTime(2026, 11, 1),
      ),
    );
    await tester.pumpWidget(KittyManagerApp(database: database));

    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Enroll a slot'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String>).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Asha Singh').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create slot'));
    await tester.pumpAndSettle();

    final slotRows = await database.select(database.kittySlots).get();
    expect(slotRows, hasLength(1));
    expect(slotRows.single.slotNumber, 1);
    expect(await database.select(database.slotHolders).get(), hasLength(1));
    expect(await database.select(database.installmentDues).get(), hasLength(2));
  });

  testWidgets('auto-populates and disables the slot number field', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(
      KittyRecord(
        id: 'kitty',
        name: 'Monthly group',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 1,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2026, 12, 1),
        graceDays: 0,
        createdAt: DateTime(2026, 11, 1),
      ),
    );
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member',
        name: 'Asha Singh',
        createdAt: DateTime(2026, 11, 1),
      ),
    );

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Enroll a slot'));
    await tester.pumpAndSettle();

    final slotField = tester.widget<TextFormField>(
      find.byKey(const ValueKey('enrollment-slot-number')),
    );
    expect(slotField.enabled, false);
    expect(slotField.controller?.text, '1');
  });

  testWidgets('recalculates the slot number after changing kitty', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
    await KittyRepository(database).save(
      KittyRecord(
        id: 'kitty-a',
        name: 'Group A',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 1,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2026, 12, 1),
        graceDays: 0,
        createdAt: DateTime(2026, 11, 1),
      ),
    );
    await KittyRepository(database).save(
      KittyRecord(
        id: 'kitty-b',
        name: 'Group B',
        mode: KittyMode.luckyDraw,
        installmentPaise: 10000,
        cycleCount: 1,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime(2026, 12, 1),
        graceDays: 0,
        createdAt: DateTime(2026, 11, 1),
      ),
    );
    await MemberRepository(database).save(
      MemberRecord(
        id: 'member',
        name: 'Asha Singh',
        createdAt: DateTime(2026, 11, 1),
      ),
    );
    await EnrollmentRepository(database).createSlot(
      kittyId: 'kitty-a',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(memberId: 'member', shareBasisPoints: 10000),
      ],
    );

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Members'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Enroll a slot'));
    await tester.pumpAndSettle();

    TextFormField slotField() => tester.widget<TextFormField>(
      find.byKey(const ValueKey('enrollment-slot-number')),
    );

    expect(slotField().controller?.text, '2');

    await tester.tap(find.byKey(const ValueKey('enrollment-kitty')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Group B').last);
    await tester.pumpAndSettle();

    expect(slotField().controller?.text, '1');
  });
}
