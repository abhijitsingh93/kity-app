import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/money.dart';
import '../../core/platform/device_integrations.dart';
import '../backup/financial_report_service.dart';

class StatementService {
  StatementService(this.database, this.documents);

  final AppDatabase database;
  final DocumentFactory documents;

  Future<List<int>> createMemberPassbook(String memberId) async {
    final report = await FinancialReportService(database)
        .createMemberReport(memberId);
    final dateFormat = DateFormat.yMMMd();
    final totals = report.totals;
    final lines = <pw.Widget>[
      pw.Header(
        level: 0,
        child: pw.Text('Member Passbook: ${report.entityName}'),
      ),
      pw.Text('Generated: ${dateFormat.format(report.generatedAt)}'),
      pw.SizedBox(height: 8),
      pw.Text('Summary', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
      pw.Table(
        border: pw.TableBorder.all(width: 0.5),
        columnWidths: const {
          0: pw.FlexColumnWidth(1),
          1: pw.FlexColumnWidth(2),
        },
        children: [
          _summaryRow(
            'Net payable',
            Money.fromPaise(totals.netPayablePaise).format(),
          ),
          _summaryRow('Paid', Money.fromPaise(totals.paidPaise).format()),
          _summaryRow(
            'Outstanding',
            Money.fromPaise(totals.outstandingPaise).format(),
          ),
          _summaryRow(
            'Overpaid',
            Money.fromPaise(totals.overpaidPaise).format(),
          ),
          _summaryRow(
            'Payouts received',
            Money.fromPaise(totals.payoutPaise).format(),
          ),
        ],
      ),
    ];
    if (report.dues.isEmpty && report.payouts.isEmpty) {
      lines.addAll([
        pw.SizedBox(height: 12),
        pw.Text('No financial activity is available for this member.'),
      ]);
    } else {
      for (final due in report.dues) {
        lines.addAll([
          pw.SizedBox(height: 12),
          pw.Text(
            '${due.kittyName} - Cycle ${due.cycleNumber} - Slot ${due.slotNumber}',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
          pw.Text('Due date: ${dateFormat.format(due.dueDate)}'),
          pw.Text('Status: ${due.status}'),
          pw.Text(
            'Installment: ${Money.fromPaise(due.installmentPaise).format()}',
          ),
          pw.Text(
            'Dividend credit: ${Money.fromPaise(due.dividendCreditPaise).format()}',
          ),
          pw.Text('Penalty: ${Money.fromPaise(due.penaltyPaise).format()}'),
          pw.Text(
            'Net payable: ${Money.fromPaise(due.netPayablePaise).format()}',
          ),
          pw.Text('Paid: ${Money.fromPaise(due.paidPaise).format()}'),
          pw.Text(
            'Outstanding: ${Money.fromPaise(due.outstandingPaise).format()}',
          ),
          if (due.overpaidPaise > 0)
            pw.Text('Overpaid: ${Money.fromPaise(due.overpaidPaise).format()}'),
          if (due.payments.isEmpty)
            pw.Text('Payments: No payments recorded.')
          else
            for (final payment in due.payments)
              pw.Text(
                'Payment: ${Money.fromPaise(payment.amountPaise).format()} · '
                '${payment.mode} · ${dateFormat.format(payment.date)}'
                '${payment.reference == null || payment.reference!.trim().isEmpty ? '' : ' · ${payment.reference}'}',
              ),
        ]);
      }
      if (report.payouts.isNotEmpty) {
        lines.addAll([
          pw.SizedBox(height: 12),
          pw.Text(
            'Payouts received',
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
        ]);
        for (final payout in report.payouts) {
          lines.add(
            pw.Text(
              '${payout.kittyName} - Cycle ${payout.cycleNumber} - '
              'Slot ${payout.slotNumber}: '
              '${Money.fromPaise(payout.amountPaise).format()} · '
              '${payout.mode} · ${dateFormat.format(payout.date)}',
            ),
          );
        }
      }
    }
    return (await documents.createPdf(lines)).toList(growable: false);
  }

  pw.TableRow _summaryRow(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(label)),
        pw.Padding(padding: const pw.EdgeInsets.all(4), child: pw.Text(value)),
      ],
    );
  }
}
