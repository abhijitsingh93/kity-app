import 'dart:convert';
import 'dart:typed_data';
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
    final rows = await (database.select(
      database.kittyCycles,
    )..where((row) => row.kittyId.equals(kittyId))).get();
    for (final cycle in rows) {
      final dues = await (database.select(
        database.installmentDues,
      )..where((row) => row.cycleId.equals(cycle.id))).get();
      for (final due in dues) {
        final holder = await (database.select(
          database.slotHolders,
        )..where((row) => row.id.equals(due.slotHolderId))).getSingle();
        final member = await (database.select(
          database.members,
        )..where((row) => row.id.equals(holder.memberId))).getSingle();
        final payments = await (database.select(
          database.payments,
        )..where((row) => row.dueId.equals(due.id))).get();
        if (payments.isEmpty) {
          buffer.writeln(
            'due,${_csv(member.name)},${cycle.cycleNumber},${due.amountPaise},'
            '${_csv(Money.fromPaise(due.amountPaise).format())},,',
          );
        } else {
          for (final payment in payments) {
            final date = DateTime.fromMillisecondsSinceEpoch(
              payment.paidAt,
              isUtc: true,
            ).toIso8601String();
            buffer.writeln(
              'payment,${_csv(member.name)},${cycle.cycleNumber},'
              '${payment.amountPaise},${_csv(Money.fromPaise(payment.amountPaise).format())},'
              '${payment.paymentMode},${_csv(date)}',
            );
          }
        }
      }
      if (cycle.payoutStatus == 'paid') {
        buffer.writeln(
          'payout,,${cycle.cycleNumber},${cycle.payoutPaise ?? 0},'
          '${_csv(Money.fromPaise(cycle.payoutPaise ?? 0).format())},,',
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
