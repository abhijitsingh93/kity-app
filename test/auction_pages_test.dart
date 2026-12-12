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
  testWidgets('records an auction bid and displays reconciled settlement', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);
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
      commissionBasisPoints: 0,
      dividendBasis: DividendBasis.slots,
      dividendDisposition: DividendDisposition.separateDistribution,
    );
    await KittyRepository(database).save(kitty);
    final members = MemberRepository(database);
    await members.save(
      MemberRecord(id: 'member-a', name: 'Asha', createdAt: DateTime(2025, 12)),
    );
    await members.save(
      MemberRecord(id: 'member-b', name: 'Bina', createdAt: DateTime(2025, 12)),
    );
    final enrollments = EnrollmentRepository(database);
    for (var index = 0; index < 2; index++) {
      await enrollments.createSlot(
        kittyId: kitty.id,
        slotNumber: index + 1,
        holders: [
          SlotHolderInput(
            memberId: index == 0 ? 'member-a' : 'member-b',
            shareBasisPoints: 10000,
          ),
        ],
      );
    }

    await tester.pumpWidget(KittyManagerApp(database: database));
    await tester.tap(find.text('Kitties'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Auction group'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Record winning bid').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, '10');
    await tester.tap(find.text('Settle cycle'));
    await tester.pumpAndSettle();

    expect(find.text('Pot ₹200 · 2 active slots'), findsNWidgets(2));
    expect(find.text('Discount ₹10'), findsOneWidget);
    expect(find.text('Organizer commission ₹0'), findsOneWidget);
    expect(find.text('Winner payout ₹190'), findsOneWidget);
    expect(find.text('Total dividends ₹10'), findsOneWidget);
    expect(await database.select(database.dividendEntries).get(), hasLength(2));
  });
}
