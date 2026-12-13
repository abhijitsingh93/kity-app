import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/domain/ids.dart';

class DrawMember {
  const DrawMember({required this.id, required this.name});

  final String id;
  final String name;
}

class DrawCycleResult {
  const DrawCycleResult({
    required this.cycleId,
    required this.cycleNumber,
    required this.dueAt,
    required this.winnerId,
    required this.winnerName,
    required this.isLocked,
  });

  final String cycleId;
  final int cycleNumber;
  final DateTime dueAt;
  final String? winnerId;
  final String? winnerName;
  final bool isLocked;
}

class MemberDrawActivity {
  const MemberDrawActivity({
    required this.kittyId,
    required this.kittyName,
    required this.result,
  });

  final String kittyId;
  final String kittyName;
  final DrawCycleResult result;
}

class DrawRepository {
  DrawRepository(this._database);

  final AppDatabase _database;

  Future<List<DrawCycleResult>> getCycles(String kittyId) async {
    final cycles =
        await (_database.select(_database.kittyCycles)
              ..where((cycle) => cycle.kittyId.equals(kittyId))
              ..orderBy([(cycle) => OrderingTerm.asc(cycle.cycleNumber)]))
            .get();
    final results = <DrawCycleResult>[];
    for (final cycle in cycles) {
      results.add(await _resultFor(cycle));
    }
    return results;
  }

  Future<List<MemberDrawActivity>> getWinsForMember(String memberId) async {
    final query =
        _database.select(_database.kittyCycles).join([
            innerJoin(
              _database.kitties,
              _database.kitties.id.equalsExp(_database.kittyCycles.kittyId),
            ),
          ])
          ..where(_database.kittyCycles.winnerMemberId.equals(memberId))
          ..orderBy([
            OrderingTerm.desc(_database.kittyCycles.dueAt),
            OrderingTerm.asc(_database.kitties.name),
          ]);

    final activities = <MemberDrawActivity>[];
    for (final row in await query.get()) {
      final cycle = row.readTable(_database.kittyCycles);
      final kitty = row.readTable(_database.kitties);
      activities.add(
        MemberDrawActivity(
          kittyId: kitty.id,
          kittyName: kitty.name,
          result: await _resultFor(cycle),
        ),
      );
    }
    return activities;
  }

  Future<List<DrawMember>> getEligibleMembers({
    required String kittyId,
    required String cycleId,
  }) async {
    final cycle = await _cycleForDraw(cycleId);
    if (cycle.kittyId != kittyId) {
      throw ArgumentError('The selected cycle does not belong to this kitty.');
    }
    return _eligibleMembers(kittyId: kittyId);
  }

  Future<DrawCycleResult> selectRandomWinner(String cycleId) {
    return _database.transaction(() async {
      final cycle = await _cycleForDraw(cycleId);
      if (cycle.winnerMemberId != null) {
        throw StateError(
          'A result already exists; use the confirmed override.',
        );
      }
      final candidates = await _eligibleMembers(kittyId: cycle.kittyId);
      if (candidates.isEmpty) {
        throw StateError('No eligible members remain for this draw.');
      }
      final winner = candidates[Random.secure().nextInt(candidates.length)];
      return _saveWinner(cycle, winner, action: 'draw_selected');
    });
  }

  Future<DrawCycleResult> selectManualWinner({
    required String cycleId,
    required String memberId,
  }) {
    return _database.transaction(() async {
      final cycle = await _cycleForDraw(cycleId);
      if (cycle.winnerMemberId != null) {
        throw StateError(
          'A result already exists; use the confirmed override.',
        );
      }
      final winner = await _eligibleMember(
        kittyId: cycle.kittyId,
        memberId: memberId,
      );
      if (winner == null) {
        throw ArgumentError(
          'The selected member is not eligible for this draw.',
        );
      }
      return _saveWinner(cycle, winner, action: 'draw_selected');
    });
  }

  Future<DrawCycleResult> lockResult(String cycleId) {
    return _database.transaction(() async {
      final cycle = await _cycleForDraw(cycleId);
      if (cycle.winnerMemberId == null) {
        throw StateError('Select a winner before locking the draw result.');
      }
      if (await _isLocked(cycleId)) {
        throw StateError('The draw result is already locked.');
      }
      await _writeAudit(
        cycleId: cycleId,
        action: 'draw_locked',
        before: {'winnerMemberId': cycle.winnerMemberId, 'locked': false},
        after: {'winnerMemberId': cycle.winnerMemberId, 'locked': true},
      );
      return _resultFor(cycle);
    });
  }

  Future<DrawCycleResult> overrideWinner({
    required String cycleId,
    required String memberId,
  }) {
    return _database.transaction(() async {
      final cycle = await _cycleForDraw(cycleId);
      final currentWinnerId = cycle.winnerMemberId;
      if (currentWinnerId == null) {
        throw StateError('There is no draw result to override.');
      }
      if (memberId == currentWinnerId) {
        throw ArgumentError('Choose a different eligible member.');
      }
      final winner = await _eligibleMember(
        kittyId: cycle.kittyId,
        memberId: memberId,
      );
      if (winner == null) {
        throw ArgumentError('The replacement member is not eligible.');
      }
      final previousWinner = await (_database.select(
        _database.members,
      )..where((member) => member.id.equals(currentWinnerId))).getSingle();
      await (_database.update(_database.kittyCycles)
            ..where((row) => row.id.equals(cycleId)))
          .write(KittyCyclesCompanion(winnerMemberId: Value(winner.id)));
      await _writeAudit(
        cycleId: cycleId,
        action: 'draw_overridden',
        before: {
          'winnerMemberId': previousWinner.id,
          'winnerName': previousWinner.name,
          'locked': await _isLocked(cycleId),
        },
        after: {
          'winnerMemberId': winner.id,
          'winnerName': winner.name,
          'locked': true,
        },
      );
      return _resultFor(cycle.copyWith(winnerMemberId: Value(winner.id)));
    });
  }

  Future<DrawCycleResult> _saveWinner(
    KittyCycle cycle,
    DrawMember winner, {
    required String action,
  }) async {
    await (_database.update(
      _database.kittyCycles,
    )..where((row) => row.id.equals(cycle.id))).write(
      KittyCyclesCompanion(
        winnerMemberId: Value(winner.id),
        winnerSlotId: const Value(null),
      ),
    );
    await _writeAudit(
      cycleId: cycle.id,
      action: action,
      before: {'winnerMemberId': null, 'locked': false},
      after: {
        'winnerMemberId': winner.id,
        'winnerName': winner.name,
        'locked': false,
      },
    );
    final updated = cycle.copyWith(
      winnerMemberId: Value(winner.id),
      winnerSlotId: const Value(null),
    );
    return _resultFor(updated);
  }

  Future<List<DrawMember>> _eligibleMembers({required String kittyId}) async {
    final previousWins =
        await (_database.select(_database.kittyCycles)..where(
              (cycle) => Expression.and([
                cycle.kittyId.equals(kittyId),
                cycle.winnerMemberId.isNotNull(),
              ]),
            ))
            .get();
    final wonMemberIds = previousWins
        .map((cycle) => cycle.winnerMemberId!)
        .toSet();
    final query =
        _database.select(_database.members).join([
          innerJoin(
            _database.slotHolders,
            _database.slotHolders.memberId.equalsExp(_database.members.id),
          ),
          innerJoin(
            _database.kittySlots,
            _database.kittySlots.id.equalsExp(_database.slotHolders.slotId),
          ),
        ])..where(
          Expression.and([
            _database.kittySlots.kittyId.equals(kittyId),
            _database.kittySlots.isActive.equals(true),
          ]),
        );
    query.orderBy([
      OrderingTerm.asc(_database.members.name),
      OrderingTerm.asc(_database.kittySlots.slotNumber),
    ]);

    final membersById = <String, DrawMember>{};
    for (final row in await query.get()) {
      final member = row.readTable(_database.members);
      if (!wonMemberIds.contains(member.id)) {
        membersById.putIfAbsent(
          member.id,
          () => DrawMember(id: member.id, name: member.name),
        );
      }
    }
    return membersById.values.toList(growable: false);
  }

  Future<DrawMember?> _eligibleMember({
    required String kittyId,
    required String memberId,
  }) async {
    for (final member in await _eligibleMembers(kittyId: kittyId)) {
      if (member.id == memberId) return member;
    }
    return null;
  }

  Future<KittyCycle> _cycleForDraw(String cycleId) async {
    final cycle = await (_database.select(
      _database.kittyCycles,
    )..where((row) => row.id.equals(cycleId))).getSingleOrNull();
    if (cycle == null) throw ArgumentError('Draw cycle not found.');
    final kitty = await (_database.select(
      _database.kitties,
    )..where((row) => row.id.equals(cycle.kittyId))).getSingle();
    if (kitty.mode != 'luckyDraw') {
      throw ArgumentError(
        'Winner draws are only available for Lucky Draw kitties.',
      );
    }
    return cycle;
  }

  Future<bool> _isLocked(String cycleId) async {
    final latestAudit =
        await (_database.select(_database.auditEntries)
              ..where(
                (entry) => Expression.and([
                  entry.entityType.equals('draw'),
                  entry.entityId.equals(cycleId),
                ]),
              )
              ..orderBy([(entry) => OrderingTerm.desc(entry.createdAt)])
              ..limit(1))
            .getSingleOrNull();
    return latestAudit?.action == 'draw_locked' ||
        latestAudit?.action == 'draw_overridden';
  }

  Future<DrawCycleResult> _resultFor(KittyCycle cycle) async {
    final winnerId = cycle.winnerMemberId;
    final winner = winnerId == null
        ? null
        : await (_database.select(
            _database.members,
          )..where((member) => member.id.equals(winnerId))).getSingle();
    return DrawCycleResult(
      cycleId: cycle.id,
      cycleNumber: cycle.cycleNumber,
      dueAt: DateTime.fromMillisecondsSinceEpoch(cycle.dueAt),
      winnerId: winnerId,
      winnerName: winner?.name,
      isLocked: await _isLocked(cycle.id),
    );
  }

  Future<void> _writeAudit({
    required String cycleId,
    required String action,
    required Map<String, Object?> before,
    required Map<String, Object?> after,
  }) {
    return _database
        .into(_database.auditEntries)
        .insert(
          AuditEntriesCompanion.insert(
            id: generateId(),
            entityType: 'draw',
            entityId: cycleId,
            action: action,
            payloadJson: jsonEncode({
              'before': before,
              'after': after,
              'recordedAt': DateTime.now().toUtc().toIso8601String(),
            }),
            createdAt: DateTime.now().toUtc().millisecondsSinceEpoch,
          ),
        );
  }
}
