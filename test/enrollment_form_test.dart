import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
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

    expect(await database.select(database.kittySlots).get(), hasLength(1));
    expect(await database.select(database.slotHolders).get(), hasLength(1));
    expect(await database.select(database.installmentDues).get(), hasLength(2));
  });
}
