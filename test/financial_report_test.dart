import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/database/app_database.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/core/platform/device_integrations.dart';
import 'package:kitty_manager/features/backup/accounting_export_service.dart';
import 'package:kitty_manager/features/backup/financial_report_service.dart';
import 'package:kitty_manager/features/kitties/kitty_model.dart';
import 'package:kitty_manager/features/kitties/kitty_repository.dart';
import 'package:kitty_manager/features/ledger/payment_repository.dart';
import 'package:kitty_manager/features/members/enrollment_repository.dart';
import 'package:kitty_manager/features/members/member_model.dart';
import 'package:kitty_manager/features/members/member_repository.dart';
import 'package:kitty_manager/features/reminders/statement_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'financial report reconciles credits penalties payments and payouts',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);

      await MemberRepository(database).save(
        MemberRecord(
          id: 'member-report',
          name: 'Asha सिंह',
          createdAt: DateTime.utc(2026, 1, 1),
        ),
      );
      await KittyRepository(database).save(
        KittyRecord(
          id: 'kitty-report',
          name: 'December Kitty',
          mode: KittyMode.luckyDraw,
          installmentPaise: 2500000,
          cycleCount: 1,
          frequency: CycleFrequency.monthly,
          firstDueDate: DateTime.utc(2026, 2, 1),
          graceDays: 0,
          createdAt: DateTime.utc(2026, 1, 1),
        ),
      );
      await EnrollmentRepository(database).createSlot(
        kittyId: 'kitty-report',
        slotNumber: 1,
        holders: const [
          SlotHolderInput(memberId: 'member-report', shareBasisPoints: 10000),
        ],
      );

      final due = await database.select(database.installmentDues).getSingle();
      await (database.update(
        database.installmentDues,
      )..where((row) => row.id.equals(due.id))).write(
        InstallmentDuesCompanion(
          dividendCreditPaise: const Value(200000),
          penaltyPaise: const Value(50000),
        ),
      );
      await PaymentRepository(database).recordPayment(
        dueId: due.id,
        amountPaise: 1000000,
        paidAt: DateTime.utc(2026, 2, 2),
        mode: PaymentMode.upi,
        reference: 'UPI, 123',
      );

      final cycle = await database.select(database.kittyCycles).getSingle();
      final holder = await database.select(database.slotHolders).getSingle();
      await database
          .into(database.payouts)
          .insert(
            PayoutsCompanion.insert(
              id: 'payout-report',
              cycleId: cycle.id,
              amountPaise: 2500000,
              paidAt: DateTime.utc(2026, 2, 3).millisecondsSinceEpoch,
              paymentMode: 'upi',
            ),
          );
      await database
          .into(database.payoutAllocations)
          .insert(
            PayoutAllocationsCompanion.insert(
              id: 'allocation-report',
              payoutId: 'payout-report',
              slotHolderId: holder.id,
              amountPaise: 2500000,
            ),
          );

      final report = await FinancialReportService(database)
          .createMemberReport('member-report');
      expect(report.entityName, 'Asha सिंह');
      expect(report.dues.single.installmentPaise, 2500000);
      expect(report.dues.single.dividendCreditPaise, 200000);
      expect(report.dues.single.penaltyPaise, 50000);
      expect(report.dues.single.netPayablePaise, 2350000);
      expect(report.dues.single.paidPaise, 1000000);
      expect(report.dues.single.outstandingPaise, 1350000);
      expect(report.totals.payoutPaise, 2500000);
      expect(report.dues.single.payments.single.reference, 'UPI, 123');

      final kittyReport = await FinancialReportService(database)
          .createKittyReport('kitty-report');
      expect(kittyReport.totals.netPayablePaise, 2350000);
      expect(kittyReport.totals.paidPaise, 1000000);
      expect(kittyReport.totals.outstandingPaise, 1350000);
      expect(kittyReport.totals.payoutPaise, 2500000);

      final selectedSummary = await FinancialReportService(database)
          .createMemberKittySummary(
            memberId: 'member-report',
            kittyId: 'kitty-report',
          );
      expect(selectedSummary.kittyName, 'December Kitty');
      expect(selectedSummary.netPayablePaise, 2350000);
      expect(selectedSummary.paidPaise, 1000000);
      expect(selectedSummary.outstandingPaise, 1350000);
      expect(selectedSummary.payoutPaise, 2500000);
      expect(selectedSummary.hasActivity, isTrue);

      final passbook = await StatementService(
        database,
        DocumentFactory(),
      ).createMemberPassbook('member-report');
      expect(passbook, isNotEmpty);

      final accounting = AccountingExportService(database, DocumentFactory());
      final csv = utf8.decode(
        await accounting.createCsvSnapshot('kitty-report'),
      );
      expect(csv, contains('record,member,slot,cycle'));
      expect(csv, contains('"Asha सिंह"'));
      expect(csv, contains('"UPI, 123"'));
      expect(csv, isNot(contains('member-report')));
      expect(csv, isNot(contains('kitty-report')));

      final workbookBytes = await accounting.createWorkbook('kitty-report');
      final workbook = Excel.decodeBytes(workbookBytes);
      expect(workbook['Summary'], isNotNull);
      expect(workbook['Transactions'], isNotNull);
      final transactionValues = workbook['Transactions'].rows
          .expand((row) => row)
          .map((cell) => cell?.value)
          .toList(growable: false);
      expect(transactionValues, contains(TextCellValue('Asha सिंह')));
      expect(transactionValues, contains(IntCellValue(2350000)));
    },
  );

  test('member passbook handles dues with zero recorded payments', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await MemberRepository(database).save(
      MemberRecord(
        id: 'member-due-no-payments',
        name: 'No Payment Member',
        createdAt: DateTime.utc(2026, 1, 1),
      ),
    );
    await KittyRepository(database).save(
      KittyRecord(
        id: 'kitty-due-no-payments',
        name: 'No Payment Kitty',
        mode: KittyMode.luckyDraw,
        installmentPaise: 100000,
        cycleCount: 1,
        frequency: CycleFrequency.monthly,
        firstDueDate: DateTime.utc(2026, 2, 1),
        graceDays: 0,
        createdAt: DateTime.utc(2026, 1, 1),
      ),
    );
    await EnrollmentRepository(database).createSlot(
      kittyId: 'kitty-due-no-payments',
      slotNumber: 1,
      holders: const [
        SlotHolderInput(
          memberId: 'member-due-no-payments',
          shareBasisPoints: 10000,
        ),
      ],
    );

    final report = await FinancialReportService(database)
        .createMemberReport('member-due-no-payments');
    expect(report.dues, hasLength(1));
    expect(report.dues.single.payments, isEmpty);
    expect(report.dues.single.outstandingPaise, 100000);

    final passbook = await StatementService(
      database,
      DocumentFactory(),
    ).createMemberPassbook('member-due-no-payments');
    expect(passbook, isNotEmpty);
  });

  test(
    'empty member and kitty reports have explicit no-activity state',
    () async {
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(database.close);
      await MemberRepository(database).save(
        MemberRecord(
          id: 'member-empty',
          name: 'No Activity',
          createdAt: DateTime.utc(2026, 1, 1),
        ),
      );
      await KittyRepository(database).save(
        KittyRecord(
          id: 'kitty-empty',
          name: 'Empty Kitty',
          mode: KittyMode.luckyDraw,
          installmentPaise: 100000,
          cycleCount: 1,
          frequency: CycleFrequency.monthly,
          firstDueDate: DateTime.utc(2026, 3, 1),
          graceDays: 0,
          createdAt: DateTime.utc(2026, 1, 1),
        ),
      );

      final memberReport = await FinancialReportService(database)
          .createMemberReport('member-empty');
      expect(memberReport.dues, isEmpty);
      expect(memberReport.payouts, isEmpty);
      expect(memberReport.totals.netPayablePaise, 0);

      final kittyReport = await FinancialReportService(database)
          .createKittyReport('kitty-empty');
      expect(kittyReport.dues, isEmpty);
      expect(kittyReport.payouts, isEmpty);

      final selectedSummary = await FinancialReportService(database)
          .createMemberKittySummary(
            memberId: 'member-empty',
            kittyId: 'kitty-empty',
          );
      expect(selectedSummary.hasActivity, isFalse);
      expect(selectedSummary.netPayablePaise, 0);
      expect(selectedSummary.paidPaise, 0);
      expect(selectedSummary.outstandingPaise, 0);
      expect(selectedSummary.payoutPaise, 0);

      final passbook = await StatementService(
        database,
        DocumentFactory(),
      ).createMemberPassbook('member-empty');
      expect(passbook, isNotEmpty);

      final accounting = AccountingExportService(database, DocumentFactory());
      final csv = utf8.decode(
        await accounting.createCsvSnapshot('kitty-empty'),
      );
      expect(csv, contains('No financial activity recorded.'));
      expect(csv, isNot(contains('kitty-empty')));
    },
  );
}
