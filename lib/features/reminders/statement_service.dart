import 'package:pdf/widgets.dart' as pw;

import '../../core/database/app_database.dart';
import '../../core/domain/money.dart';
import '../../core/platform/device_integrations.dart';

class StatementService {
  StatementService(this.database, this.documents);

  final AppDatabase database;
  final DocumentFactory documents;

  Future<List<int>> createMemberPassbook(String memberId) async {
    final member = await (database.select(
      database.members,
    )..where((row) => row.id.equals(memberId))).getSingle();
    final holderRows = await (database.select(
      database.slotHolders,
    )..where((row) => row.memberId.equals(memberId))).get();
    final lines = <pw.Widget>[
      pw.Header(
        level: 0,
        child: pw.Text('Member Passbook: ${member.name}'),
      ),
    ];
    var totalPaid = 0;
    var totalOutstanding = 0;
    for (final holder in holderRows) {
      final dues = await (database.select(
        database.installmentDues,
      )..where((row) => row.slotHolderId.equals(holder.id))).get();
      for (final due in dues) {
        final payments = await (database.select(
          database.payments,
        )..where((row) => row.dueId.equals(due.id))).get();
        final paid = payments.fold<int>(
          0,
          (sum, payment) => sum + payment.amountPaise,
        );
        totalPaid += paid;
        totalOutstanding += (due.amountPaise - due.dividendCreditPaise - paid)
            .clamp(0, due.amountPaise);
        lines.add(pw.Text(
          'Due ${due.id}: ${Money.fromPaise(due.amountPaise).format()} · '
          'Paid ${Money.fromPaise(paid).format()}',
        ));
      }
    }
    lines.add(pw.Text(
      'Summary: Paid ${Money.fromPaise(totalPaid).format()} · '
      'Outstanding ${Money.fromPaise(totalOutstanding).format()}',
    ));
    return (await documents.createPdf(lines)).toList(growable: false);
  }
}
