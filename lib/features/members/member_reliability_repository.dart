import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';

enum ReliabilityTag { reliable, watch, defaulted }

class MemberReliabilityRecord {
  const MemberReliabilityRecord({
    required this.id,
    required this.memberId,
    required this.tag,
    required this.createdAt,
    this.kittyId,
    this.note,
  });

  final String id;
  final String memberId;
  final ReliabilityTag tag;
  final DateTime createdAt;
  final String? kittyId;
  final String? note;
}

class MemberReliabilityRepository {
  MemberReliabilityRepository(this._database);

  final AppDatabase _database;

  Future<MemberReliabilityRecord> record({
    required String memberId,
    required ReliabilityTag tag,
    String? kittyId,
    String? note,
  }) async {
    final previous = await (_database.select(_database.memberReliability)
          ..where((row) => row.memberId.equals(memberId))
          ..orderBy([(row) => OrderingTerm.desc(row.createdAt)])
          ..limit(1))
        .getSingleOrNull();
    final now = DateTime.now().millisecondsSinceEpoch;
    final createdAt = previous != null && previous.createdAt >= now
        ? DateTime.fromMillisecondsSinceEpoch(previous.createdAt + 1)
        : DateTime.fromMillisecondsSinceEpoch(now);
    final record = MemberReliabilityRecord(
      id: generateId(),
      memberId: memberId,
      tag: tag,
      createdAt: createdAt,
      kittyId: kittyId,
      note: note,
    );
    await _database
        .into(_database.memberReliability)
        .insert(
          MemberReliabilityCompanion.insert(
            id: record.id,
            memberId: record.memberId,
            kittyId: Value(record.kittyId),
            tag: record.tag.name,
            note: Value(record.note),
            createdAt: record.createdAt.millisecondsSinceEpoch,
          ),
        );
    return record;
  }

  Future<List<MemberReliabilityRecord>> getForMember(String memberId) async {
    final rows =
        await (_database.select(_database.memberReliability)
              ..where((row) => row.memberId.equals(memberId))
              ..orderBy([(row) => OrderingTerm.desc(row.createdAt)]))
            .get();
    return rows
        .map(
          (row) => MemberReliabilityRecord(
            id: row.id,
            memberId: row.memberId,
            tag: ReliabilityTag.values.byName(row.tag),
            createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
            kittyId: row.kittyId,
            note: row.note,
          ),
        )
        .toList(growable: false);
  }
}
