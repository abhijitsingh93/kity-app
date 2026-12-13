import 'dart:typed_data';

import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/database/app_database.dart';
import '../../core/domain/cycle_schedule.dart';
import '../../core/domain/money.dart';
import '../../core/platform/device_integrations.dart';
import '../kitties/kitty_model.dart';
import '../kitties/kitty_repository.dart';
import '../members/enrollment_repository.dart';
import '../members/member_model.dart';
import '../members/member_repository.dart';

class ProfileExportService {
  ProfileExportService(this.database, this.documents);

  final AppDatabase database;
  final DocumentFactory documents;

  Future<Uint8List> createMemberPdf({String? memberId}) async {
    final members = await _loadMembers(memberId);
    final pages = <pw.Widget>[
      pw.Header(level: 0, child: pw.Text('Member profiles')),
    ];
    for (var index = 0; index < members.length; index++) {
      if (index > 0) pages.add(pw.Divider());
      pages.addAll(_memberPdfWidgets(members[index]));
    }
    return documents.createPdf(pages);
  }

  Future<Uint8List> createMemberWorkbook({String? memberId}) async {
    final members = await _loadMembers(memberId);
    return documents.createWorkbook((workbook) {
      final sheet = workbook['Member Profiles'];
      for (var index = 0; index < members.length; index++) {
        if (index > 0) sheet.appendRow([TextCellValue('')]);
        _appendMemberProfile(sheet, members[index]);
      }
    });
  }

  Future<Uint8List> createKittyPdf({String? kittyId}) async {
    final profiles = await _loadKittyProfiles(kittyId);
    final pages = <pw.Widget>[
      pw.Header(level: 0, child: pw.Text('Kitty profiles')),
    ];
    for (var index = 0; index < profiles.length; index++) {
      if (index > 0) pages.add(pw.Divider());
      pages.addAll(_kittyPdfWidgets(profiles[index]));
    }
    return documents.createPdf(pages);
  }

  Future<Uint8List> createKittyWorkbook({String? kittyId}) async {
    final profiles = await _loadKittyProfiles(kittyId);
    return documents.createWorkbook((workbook) {
      final sheet = workbook['Kitty Profiles'];
      for (var index = 0; index < profiles.length; index++) {
        if (index > 0) sheet.appendRow([TextCellValue('')]);
        _appendKittyProfile(sheet, profiles[index]);
      }
    });
  }

  Future<List<MemberRecord>> _loadMembers(String? memberId) async {
    final repository = MemberRepository(database);
    final members = memberId == null
        ? await repository.getAll()
        : [
            await repository.findById(memberId) ??
                (throw ArgumentError('Member not found.')),
          ];
    if (members.isEmpty) {
      throw StateError('No members to export.');
    }
    return members;
  }

  Future<List<_KittyProfile>> _loadKittyProfiles(String? kittyId) async {
    final repository = KittyRepository(database);
    final kitties = kittyId == null
        ? await repository.getAll()
        : [
            await repository.findById(kittyId) ??
                (throw ArgumentError('Kitty not found.')),
          ];
    if (kitties.isEmpty) {
      throw StateError('No kitties to export.');
    }
    final enrollment = EnrollmentRepository(database);
    final profiles = <_KittyProfile>[];
    for (final kitty in kitties) {
      profiles.add(
        _KittyProfile(
          kitty: kitty,
          holders: await enrollment.getSlotHoldersForKitty(kitty.id),
          cycles: await repository.getCycles(kitty.id),
        ),
      );
    }
    return profiles;
  }

  List<pw.Widget> _memberPdfWidgets(MemberRecord member) {
    return [
      pw.Text(
        member.name,
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 8),
      _pdfTable(_memberFields(member)),
    ];
  }

  List<pw.Widget> _kittyPdfWidgets(_KittyProfile profile) {
    final kitty = profile.kitty;
    final widgets = <pw.Widget>[
      pw.Text(
        kitty.name,
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 8),
      _pdfTable(_kittyFields(kitty)),
      pw.SizedBox(height: 12),
      pw.Text(
        'Associated members and slots',
        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      ),
    ];
    if (profile.holders.isEmpty) {
      widgets.add(pw.Text('No members are enrolled in this kitty.'));
    } else {
      widgets.add(
        _pdfTable([
          for (final holder in profile.holders)
            [
              'Slot ${holder.slotNumber}',
              '${holder.memberName} · '
                  '${_percent(holder.shareBasisPoints)} · '
                  '${holder.isSlotActive ? 'Active' : 'Inactive'}',
            ],
        ]),
      );
    }
    widgets.addAll([
      pw.SizedBox(height: 12),
      pw.Text(
        'Scheduled cycles',
        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      ),
    ]);
    if (profile.cycles.isEmpty) {
      widgets.add(pw.Text('No cycles are scheduled.'));
    } else {
      widgets.add(
        _pdfTable([
          for (final cycle in profile.cycles)
            [
              'Cycle ${cycle.cycleNumber}',
              _date(DateTime.fromMillisecondsSinceEpoch(cycle.dueAt)),
            ],
        ]),
      );
    }
    return widgets;
  }

  pw.Table _pdfTable(List<List<String>> rows) {
    return pw.Table(
      border: pw.TableBorder.all(width: 0.5),
      columnWidths: const {0: pw.FlexColumnWidth(1), 1: pw.FlexColumnWidth(2)},
      children: [
        for (final row in rows)
          pw.TableRow(
            children: [
              pw.Padding(
                padding: const pw.EdgeInsets.all(4),
                child: pw.Text(row[0]),
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.all(4),
                child: pw.Text(row[1]),
              ),
            ],
          ),
      ],
    );
  }

  void _appendMemberProfile(Sheet sheet, MemberRecord member) {
    sheet.appendRow([
      TextCellValue('Member profile'),
      TextCellValue(member.name),
    ]);
    for (final field in _memberFields(member)) {
      sheet.appendRow([TextCellValue(field[0]), TextCellValue(field[1])]);
    }
  }

  void _appendKittyProfile(Sheet sheet, _KittyProfile profile) {
    final kitty = profile.kitty;
    sheet.appendRow([
      TextCellValue('Kitty profile'),
      TextCellValue(kitty.name),
    ]);
    for (final field in _kittyFields(kitty)) {
      sheet.appendRow([TextCellValue(field[0]), TextCellValue(field[1])]);
    }
    sheet.appendRow([
      TextCellValue('Associated members and slots'),
      TextCellValue(''),
    ]);
    if (profile.holders.isEmpty) {
      sheet.appendRow([
        TextCellValue('Enrollment'),
        TextCellValue('No members are enrolled in this kitty.'),
      ]);
    } else {
      for (final holder in profile.holders) {
        sheet.appendRow([
          TextCellValue('Slot ${holder.slotNumber}'),
          TextCellValue(
            '${holder.memberName} · ${_percent(holder.shareBasisPoints)} · '
            '${holder.isSlotActive ? 'Active' : 'Inactive'}',
          ),
        ]);
      }
    }
    sheet.appendRow([TextCellValue('Scheduled cycles'), TextCellValue('')]);
    if (profile.cycles.isEmpty) {
      sheet.appendRow([
        TextCellValue('Schedule'),
        TextCellValue('No cycles are scheduled.'),
      ]);
    } else {
      for (final cycle in profile.cycles) {
        sheet.appendRow([
          TextCellValue('Cycle ${cycle.cycleNumber}'),
          TextCellValue(
            _date(DateTime.fromMillisecondsSinceEpoch(cycle.dueAt)),
          ),
        ]);
      }
    }
  }

  List<List<String>> _memberFields(MemberRecord member) {
    return [
      ['Name', member.name],
      ['Phone', _optional(member.phone)],
      ['UPI ID', _optional(member.upiId)],
      ['Notes', _optional(member.notes)],
      ['Nominee', _optional(member.nominee)],
      ['Reference', _optional(member.reference)],
      ['Created', _date(member.createdAt)],
    ];
  }

  List<List<String>> _kittyFields(KittyRecord kitty) {
    return [
      ['Name', kitty.name],
      ['Mode', _kittyMode(kitty.mode)],
      ['Status', _label(kitty.status)],
      ['Installment', Money.fromPaise(kitty.installmentPaise).format()],
      ['Cycle count', kitty.cycleCount.toString()],
      ['Frequency', _frequency(kitty.frequency)],
      ['First due date', _date(kitty.firstDueDate)],
      ['Grace days', kitty.graceDays.toString()],
      ['Created', _date(kitty.createdAt)],
      [
        'Redeemed',
        kitty.redeemedAt == null ? 'Not applicable' : _date(kitty.redeemedAt!),
      ],
      [
        'Commission',
        kitty.commissionBasisPoints == null
            ? 'Not applicable'
            : _percent(kitty.commissionBasisPoints!),
      ],
      [
        'Dividend basis',
        kitty.dividendBasis == null
            ? 'Not applicable'
            : _label(kitty.dividendBasis!.name),
      ],
      [
        'Dividend disposition',
        kitty.dividendDisposition == null
            ? 'Not applicable'
            : _label(kitty.dividendDisposition!.name),
      ],
      [
        'Retail bonus kind',
        kitty.retailBonusKind == null
            ? 'Not applicable'
            : _label(kitty.retailBonusKind!.name),
      ],
      [
        'Retail bonus value',
        kitty.retailBonusValue == null
            ? 'Not applicable'
            : kitty.retailBonusValue.toString(),
      ],
      [
        'Redemption mode',
        kitty.redemptionMode == null
            ? 'Not applicable'
            : _label(kitty.redemptionMode!.name),
      ],
      [
        'Late fee kind',
        kitty.lateFeeKind == null
            ? 'Not applicable'
            : _label(kitty.lateFeeKind!),
      ],
      [
        'Late fee amount',
        kitty.lateFeePaise == null
            ? 'Not applicable'
            : Money.fromPaise(kitty.lateFeePaise!).format(),
      ],
      [
        'Late fee percentage',
        kitty.lateFeeBasisPoints == null
            ? 'Not applicable'
            : _percent(kitty.lateFeeBasisPoints!),
      ],
    ];
  }

  String _optional(String? value) =>
      value == null || value.trim().isEmpty ? 'Not provided' : value.trim();

  String _date(DateTime value) => DateFormat.yMMMd().format(value);

  String _percent(int basisPoints) =>
      '${(basisPoints / 100).toStringAsFixed(basisPoints % 100 == 0 ? 0 : 2)}%';

  String _kittyMode(KittyMode mode) => switch (mode) {
    KittyMode.luckyDraw => 'Lucky draw',
    KittyMode.auction => 'Auction',
    KittyMode.retailGold => 'Retail/Gold',
  };

  String _frequency(CycleFrequency frequency) => switch (frequency) {
    CycleFrequency.weekly => 'Weekly',
    CycleFrequency.biWeekly => 'Bi-weekly',
    CycleFrequency.monthly => 'Monthly',
  };

  String _label(String value) {
    final spaced = value.replaceAllMapped(
      RegExp(r'([a-z])([A-Z])'),
      (match) => '${match.group(1)} ${match.group(2)}',
    );
    return spaced.isEmpty
        ? spaced
        : '${spaced[0].toUpperCase()}${spaced.substring(1)}';
  }
}

class _KittyProfile {
  const _KittyProfile({
    required this.kitty,
    required this.holders,
    required this.cycles,
  });

  final KittyRecord kitty;
  final List<KittySlotHolderDetails> holders;
  final List<KittyCycle> cycles;
}
