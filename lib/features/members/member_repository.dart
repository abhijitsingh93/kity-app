import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';
import '../../core/domain/local_repository.dart';
import 'member_model.dart';

class MemberRepository implements LocalRepository<MemberRecord> {
  MemberRepository(this._database);

  final AppDatabase _database;

  @override
  Future<MemberRecord?> findById(String id) async {
    final row = await (_database.select(
      _database.members,
    )..where((member) => member.id.equals(id))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<List<MemberRecord>> getAll() async {
    final rows = await (_database.select(
      _database.members,
    )..orderBy([(member) => OrderingTerm.asc(member.name)])).get();
    return rows.map(_fromRow).toList(growable: false);
  }

  @override
  Future<void> save(MemberRecord member) async {
    final validationError = member.validate();
    if (validationError != null) {
      throw ArgumentError(validationError);
    }
    await _database
        .into(_database.members)
        .insertOnConflictUpdate(
          MembersCompanion.insert(
            id: member.id,
            name: member.name.trim(),
            phone: Value(_optionalText(member.phone)),
            upiId: Value(_optionalText(member.upiId)),
            notes: Value(_optionalText(member.notes)),
            nominee: Value(_optionalText(member.nominee)),
            reference: Value(_optionalText(member.reference)),
            createdAt: member.createdAt.millisecondsSinceEpoch,
          ),
        );
  }

  Future<MemberRecord> create({
    required String name,
    String? phone,
    String? upiId,
    String? notes,
    String? nominee,
    String? reference,
  }) async {
    final member = MemberRecord(
      id: generateId(),
      name: name,
      phone: phone,
      upiId: upiId,
      notes: notes,
      nominee: nominee,
      reference: reference,
      createdAt: DateTime.now(),
    );
    await save(member);
    return member;
  }

  MemberRecord _fromRow(Member row) {
    return MemberRecord(
      id: row.id,
      name: row.name,
      phone: row.phone,
      upiId: row.upiId,
      notes: row.notes,
      nominee: row.nominee,
      reference: row.reference,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  String? _optionalText(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
