import 'dart:convert';
import 'dart:typed_data';

import 'package:excel/excel.dart';

import '../../core/database/app_database.dart';
import '../../core/platform/device_integrations.dart';
import 'financial_report_service.dart';

class AccountingExportService {
  AccountingExportService(this.database, this.documents);

  final AppDatabase database;
  final DocumentFactory documents;

  Future<Uint8List> createCsvSnapshot(String kittyId) async {
    final report = await FinancialReportService(database)
        .createKittyReport(kittyId);
    final totals = report.totals;
    final buffer = StringBuffer()
      ..writeln(
        'record,member,slot,cycle,dueDate,transactionDate,installmentPaise,'
        'dividendCreditPaise,penaltyPaise,netPayablePaise,paidPaise,'
        'outstandingPaise,overpaidPaise,payoutPaise,paymentMode,reference,status',
      )
      ..writeln(
        _csvRow([
          'summary',
          report.entityName,
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          totals.netPayablePaise.toString(),
          totals.paidPaise.toString(),
          totals.outstandingPaise.toString(),
          totals.overpaidPaise.toString(),
          totals.payoutPaise.toString(),
          '',
          '',
          'Report totals',
        ]),
      );
    if (report.dues.isEmpty && report.payouts.isEmpty) {
      buffer.writeln(
        _csvRow([
          'empty',
          report.entityName,
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          'No financial activity recorded.',
        ]),
      );
    }
    for (final due in report.dues) {
      buffer.writeln(
        _csvRow([
          'due',
          due.memberName,
          due.slotNumber.toString(),
          due.cycleNumber.toString(),
          due.dueDate.toUtc().toIso8601String(),
          '',
          due.installmentPaise.toString(),
          due.dividendCreditPaise.toString(),
          due.penaltyPaise.toString(),
          due.netPayablePaise.toString(),
          due.paidPaise.toString(),
          due.outstandingPaise.toString(),
          due.overpaidPaise.toString(),
          '',
          '',
          '',
          due.status,
        ]),
      );
      for (final payment in due.payments) {
        buffer.writeln(
          _csvRow([
            'payment',
            due.memberName,
            due.slotNumber.toString(),
            due.cycleNumber.toString(),
            '',
            payment.date.toUtc().toIso8601String(),
            '',
            '',
            '',
            '',
            payment.amountPaise.toString(),
            '',
            '',
            '',
            payment.mode,
            payment.reference ?? '',
            'Paid',
          ]),
        );
      }
    }
    for (final payout in report.payouts) {
      buffer.writeln(
        _csvRow([
          'payout',
          payout.memberName,
          payout.slotNumber.toString(),
          payout.cycleNumber.toString(),
          '',
          payout.date.toUtc().toIso8601String(),
          '',
          '',
          '',
          '',
          '',
          '',
          '',
          payout.amountPaise.toString(),
          payout.mode,
          '',
          'Paid',
        ]),
      );
    }
    return Uint8List.fromList(utf8.encode(buffer.toString()));
  }

  Future<Uint8List> createWorkbook(String kittyId) async {
    final report = await FinancialReportService(database)
        .createKittyReport(kittyId);
    final totals = report.totals;
    return documents.createWorkbook((workbook) {
      final summary = workbook['Summary'];
      summary.appendRow([
        TextCellValue('Kitty'),
        TextCellValue(report.entityName),
      ]);
      summary.appendRow([
        TextCellValue('Generated'),
        TextCellValue(report.generatedAt.toUtc().toIso8601String()),
      ]);
      summary.appendRow([
        TextCellValue('Net payable (paise)'),
        IntCellValue(totals.netPayablePaise),
      ]);
      summary.appendRow([
        TextCellValue('Paid (paise)'),
        IntCellValue(totals.paidPaise),
      ]);
      summary.appendRow([
        TextCellValue('Outstanding (paise)'),
        IntCellValue(totals.outstandingPaise),
      ]);
      summary.appendRow([
        TextCellValue('Overpaid (paise)'),
        IntCellValue(totals.overpaidPaise),
      ]);
      summary.appendRow([
        TextCellValue('Payouts (paise)'),
        IntCellValue(totals.payoutPaise),
      ]);
      if (report.dues.isEmpty && report.payouts.isEmpty) {
        summary.appendRow([
          TextCellValue('Activity'),
          TextCellValue('No financial activity recorded.'),
        ]);
      }

      final transactions = workbook['Transactions'];
      transactions.appendRow([
        TextCellValue('Record'),
        TextCellValue('Member'),
        TextCellValue('Slot'),
        TextCellValue('Cycle'),
        TextCellValue('Due date'),
        TextCellValue('Transaction date'),
        TextCellValue('Installment paise'),
        TextCellValue('Dividend credit paise'),
        TextCellValue('Penalty paise'),
        TextCellValue('Net payable paise'),
        TextCellValue('Paid paise'),
        TextCellValue('Outstanding paise'),
        TextCellValue('Overpaid paise'),
        TextCellValue('Payout paise'),
        TextCellValue('Payment mode'),
        TextCellValue('Reference'),
        TextCellValue('Status'),
      ]);
      for (final due in report.dues) {
        transactions.appendRow([
          TextCellValue('Due'),
          TextCellValue(due.memberName),
          IntCellValue(due.slotNumber),
          IntCellValue(due.cycleNumber),
          TextCellValue(due.dueDate.toUtc().toIso8601String()),
          TextCellValue(''),
          IntCellValue(due.installmentPaise),
          IntCellValue(due.dividendCreditPaise),
          IntCellValue(due.penaltyPaise),
          IntCellValue(due.netPayablePaise),
          IntCellValue(due.paidPaise),
          IntCellValue(due.outstandingPaise),
          IntCellValue(due.overpaidPaise),
          IntCellValue(0),
          TextCellValue(''),
          TextCellValue(''),
          TextCellValue(due.status),
        ]);
        for (final payment in due.payments) {
          transactions.appendRow([
            TextCellValue('Payment'),
            TextCellValue(due.memberName),
            IntCellValue(due.slotNumber),
            IntCellValue(due.cycleNumber),
            TextCellValue(''),
            TextCellValue(payment.date.toUtc().toIso8601String()),
            IntCellValue(0),
            IntCellValue(0),
            IntCellValue(0),
            IntCellValue(0),
            IntCellValue(payment.amountPaise),
            IntCellValue(0),
            IntCellValue(0),
            IntCellValue(0),
            TextCellValue(payment.mode),
            TextCellValue(payment.reference ?? ''),
            TextCellValue('Paid'),
          ]);
        }
      }
      for (final payout in report.payouts) {
        transactions.appendRow([
          TextCellValue('Payout'),
          TextCellValue(payout.memberName),
          IntCellValue(payout.slotNumber),
          IntCellValue(payout.cycleNumber),
          TextCellValue(''),
          TextCellValue(payout.date.toUtc().toIso8601String()),
          IntCellValue(0),
          IntCellValue(0),
          IntCellValue(0),
          IntCellValue(0),
          IntCellValue(0),
          IntCellValue(0),
          IntCellValue(0),
          IntCellValue(payout.amountPaise),
          TextCellValue(payout.mode),
          TextCellValue(''),
          TextCellValue('Paid'),
        ]);
      }
    });
  }

  String _csvRow(List<String> values) =>
      values.map((value) => _csv(value)).join(',');

  String _csv(String value) =>
      '"${value.replaceAll('"', '""').replaceAll('\r', ' ').replaceAll('\n', ' ')}"';
}
