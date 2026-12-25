import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:excel/excel.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/money.dart';
import '../../core/platform/device_integrations.dart';

class AccountingExportService {
  AccountingExportService(this.database, this.documents);

  final AppDatabase database;
  final DocumentFactory documents;

  Future<Uint8List> createCsvSnapshot(String kittyId) async {
    final kitty = await (database.select(
      database.kitties,
    )..where((row) => row.id.equals(kittyId))).getSingleOrNull();
    if (kitty == null) throw ArgumentError('Kitty not found.');
    final buffer = StringBuffer()
      ..writeln('record,member,cycle,amountPaise,amountDisplay,paymentMode,date');
    final ledgerRows = await database
        .customSelect(
          '''
          SELECT c.cycle_number AS cycle_number,
                 c.payout_status AS payout_status,
                 c.payout_paise AS payout_paise,
                 d.id AS due_id,
                 d.amount_paise AS due_amount,
                 m.name AS member_name,
                 p.amount_paise AS payment_amount,
                 p.payment_mode AS payment_mode,
                 p.paid_at AS paid_at
          FROM kitty_cycles c
          LEFT JOIN installment_dues d ON d.cycle_id = c.id
          LEFT JOIN slot_holders h ON h.id = d.slot_holder_id
          LEFT JOIN members m ON m.id = h.member_id
          LEFT JOIN payments p ON p.due_id = d.id
          WHERE c.kitty_id = ?
          ORDER BY c.cycle_number ASC, m.name ASC, p.paid_at ASC
          ''',
          variables: [Variable.withString(kittyId)],
        )
        .get();
    final emittedDueIds = <String>{};
    final emittedPayoutCycles = <int>{};
    for (final row in ledgerRows) {
      final cycleNumber = row.read<int>('cycle_number');
      final dueId = row.readNullable<String>('due_id');
      if (dueId != null && !emittedDueIds.contains(dueId)) {
        final paymentAmount = row.readNullable<int>('payment_amount');
        if (paymentAmount == null) {
          final memberName = row.read<String>('member_name');
          final dueAmount = row.read<int>('due_amount');
          buffer.writeln(
            'due,${_csv(memberName)},$cycleNumber,$dueAmount,'
            '${_csv(Money.fromPaise(dueAmount).format())},,',
          );
          emittedDueIds.add(dueId);
        }
      }
      final paymentAmount = row.readNullable<int>('payment_amount');
      if (paymentAmount != null) {
        final memberName = row.read<String>('member_name');
        final paymentMode = row.read<String>('payment_mode');
        final paidAt = row.read<int>('paid_at');
        final date = DateTime.fromMillisecondsSinceEpoch(
          paidAt,
          isUtc: true,
        ).toIso8601String();
        buffer.writeln(
          'payment,${_csv(memberName)},$cycleNumber,'
          '$paymentAmount,${_csv(Money.fromPaise(paymentAmount).format())},'
          '$paymentMode,${_csv(date)}',
        );
      }
      if (row.read<String>('payout_status') == 'paid' &&
          emittedPayoutCycles.add(cycleNumber)) {
        final payoutPaise = row.readNullable<int>('payout_paise') ?? 0;
        buffer.writeln(
          'payout,,$cycleNumber,$payoutPaise,'
          '${_csv(Money.fromPaise(payoutPaise).format())},,',
        );
      }
    }
    return Uint8List.fromList(utf8.encode(buffer.toString()));
  }

  Future<Uint8List> createWorkbook(String kittyId) async {
    final kitty = await (database.select(
      database.kitties,
    )..where((row) => row.id.equals(kittyId))).getSingle();
    final csv = utf8.decode(await createCsvSnapshot(kittyId));
    final lines = csv.split('\n').where((line) => line.isNotEmpty).toList();
    return documents.createWorkbook((workbook) {
      final sheet = workbook['Accounting'];
      sheet.appendRow([TextCellValue('kitty'), TextCellValue(kitty.name)]);
      for (final line in lines) {
        sheet.appendRow([
          for (final column in line.split(','))
            TextCellValue(column.replaceAll('"', '').trim()),
        ]);
      }
    });
  }

  String _csv(String value) => '"${value.replaceAll('"', '""')}"';
}
