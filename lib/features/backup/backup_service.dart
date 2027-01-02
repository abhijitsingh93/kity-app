import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';

class ValidatedBackup {
  const ValidatedBackup({required this.version, required this.payload});

  final int version;
  final Map<String, Object?> payload;
}

class EncryptedBackupService {
  EncryptedBackupService(this.database);

  final AppDatabase database;
  final AesGcm _cipher = AesGcm.with256bits();
  final Pbkdf2 _kdf = Pbkdf2.hmacSha256(iterations: 100000, bits: 256);

  Future<Uint8List> exportBackup(String secret) async {
    final kitties = await database.select(database.kitties).get();
    final members = await database.select(database.members).get();
    final slots = await database.select(database.kittySlots).get();
    final holders = await database.select(database.slotHolders).get();
    final cycles = await database.select(database.kittyCycles).get();
    final dues = await database.select(database.installmentDues).get();
    final payments = await database.select(database.payments).get();
    final payouts = await database.select(database.payouts).get();
    final allocations = await database.select(database.payoutAllocations).get();
    final retailValuations = await database
        .select(database.retailValuations)
        .get();
    final dividendEntries = await database
        .select(database.dividendEntries)
        .get();
    final memberReliability = await database
        .select(database.memberReliability)
        .get();
    final audit = await database.select(database.auditEntries).get();
    final payload = <String, Object?>{
      'kitties': kitties
          .map(
            (row) => {
              'id': row.id,
              'name': row.name,
              'mode': row.mode,
              'installmentPaise': row.installmentPaise,
              'cycleCount': row.cycleCount,
              'frequency': row.frequency,
              'firstDueAt': row.firstDueAt,
              'commissionBasisPoints': row.commissionBasisPoints,
              'dividendBasis': row.dividendBasis,
              'dividendDisposition': row.dividendDisposition,
              'retailBonusKind': row.retailBonusKind,
              'retailBonusValue': row.retailBonusValue,
              'redemptionMode': row.redemptionMode,
              'graceDays': row.graceDays,
              'lateFeeKind': row.lateFeeKind,
              'lateFeePaise': row.lateFeePaise,
              'lateFeeBasisPoints': row.lateFeeBasisPoints,
              'status': row.status,
              'redeemedAt': row.redeemedAt,
              'createdAt': row.createdAt,
            },
          )
          .toList(),
      'members': members
          .map(
            (row) => {
              'id': row.id,
              'name': row.name,
              'phone': row.phone,
              'upiId': row.upiId,
              'notes': row.notes,
              'nominee': row.nominee,
              'reference': row.reference,
              'createdAt': row.createdAt,
            },
          )
          .toList(),
      'slots': slots
          .map(
            (row) => {
              'id': row.id,
              'kittyId': row.kittyId,
              'slotNumber': row.slotNumber,
              'isActive': row.isActive,
            },
          )
          .toList(),
      'holders': holders
          .map(
            (row) => {
              'id': row.id,
              'slotId': row.slotId,
              'memberId': row.memberId,
              'shareBasisPoints': row.shareBasisPoints,
            },
          )
          .toList(),
      'cycles': cycles
          .map(
            (row) => {
              'id': row.id,
              'kittyId': row.kittyId,
              'cycleNumber': row.cycleNumber,
              'dueAt': row.dueAt,
              'isFreeInstallment': row.isFreeInstallment,
              'retailBonusPaise': row.retailBonusPaise,
              'winnerMemberId': row.winnerMemberId,
              'winnerSlotId': row.winnerSlotId,
              'bidDiscountPaise': row.bidDiscountPaise,
              'commissionPaise': row.commissionPaise,
              'payoutPaise': row.payoutPaise,
              'payoutStatus': row.payoutStatus,
              'payoutAt': row.payoutAt,
            },
          )
          .toList(),
      'dues': dues
          .map(
            (row) => {
              'id': row.id,
              'cycleId': row.cycleId,
              'slotHolderId': row.slotHolderId,
              'amountPaise': row.amountPaise,
              'penaltyPaise': row.penaltyPaise,
              'dividendCreditPaise': row.dividendCreditPaise,
            },
          )
          .toList(),
      'payments': payments
          .map(
            (row) => {
              'id': row.id,
              'dueId': row.dueId,
              'amountPaise': row.amountPaise,
              'paidAt': row.paidAt,
              'paymentMode': row.paymentMode,
              'reference': row.reference,
              'notes': row.notes,
              'receiptUri': row.receiptUri,
            },
          )
          .toList(),
      'payouts': payouts
          .map(
            (row) => {
              'id': row.id,
              'cycleId': row.cycleId,
              'amountPaise': row.amountPaise,
              'paidAt': row.paidAt,
              'paymentMode': row.paymentMode,
              'status': row.status,
              'receiptUri': row.receiptUri,
              'signatureUri': row.signatureUri,
            },
          )
          .toList(),
      'allocations': allocations
          .map(
            (row) => {
              'id': row.id,
              'payoutId': row.payoutId,
              'slotHolderId': row.slotHolderId,
              'amountPaise': row.amountPaise,
            },
          )
          .toList(),
      'retailValuations': retailValuations
          .map(
            (row) => {
              'id': row.id,
              'cycleId': row.cycleId,
              'slotId': row.slotId,
              'goldRatePaisePerGram': row.goldRatePaisePerGram,
              'lockedWeightMilliGrams': row.lockedWeightMilliGrams,
              'cashValuePaise': row.cashValuePaise,
            },
          )
          .toList(),
      'dividendEntries': dividendEntries
          .map(
            (row) => {
              'id': row.id,
              'cycleId': row.cycleId,
              'recipientType': row.recipientType,
              'recipientId': row.recipientId,
              'amountPaise': row.amountPaise,
              'disposition': row.disposition,
              'dueId': row.dueId,
            },
          )
          .toList(),
      'memberReliability': memberReliability
          .map(
            (row) => {
              'id': row.id,
              'memberId': row.memberId,
              'kittyId': row.kittyId,
              'tag': row.tag,
              'note': row.note,
              'createdAt': row.createdAt,
            },
          )
          .toList(),
      'auditEntries': audit
          .map(
            (row) => {
              'id': row.id,
              'entityType': row.entityType,
              'entityId': row.entityId,
              'action': row.action,
              'payloadJson': row.payloadJson,
              'createdAt': row.createdAt,
            },
          )
          .toList(),
    };
    final random = Random.secure();
    final salt = List<int>.generate(16, (_) => random.nextInt(256));
    final nonce = List<int>.generate(12, (_) => random.nextInt(256));
    final key = await _kdf.deriveKeyFromPassword(password: secret, nonce: salt);
    final box = await _cipher.encrypt(
      utf8.encode(jsonEncode({'version': 1, 'payload': payload})),
      secretKey: key,
      nonce: nonce,
    );
    return Uint8List.fromList(
      utf8.encode(
        jsonEncode({
          'format': 'kitty-manager-backup',
          'version': 1,
          'salt': base64Url.encode(salt),
          'nonce': base64Url.encode(nonce),
          'ciphertext': base64Url.encode(box.cipherText),
          'mac': base64Url.encode(box.mac.bytes),
        }),
      ),
    );
  }

  Future<ValidatedBackup> validate(Uint8List bytes, String secret) async {
    try {
      final document = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      if (document['format'] != 'kitty-manager-backup') {
        throw const FormatException('This is not a Kitty Manager backup.');
      }
      final version = document['version'] as int?;
      if (version != 1) {
        throw const FormatException(
          'Unsupported or incompatible backup version.',
        );
      }
      final salt = base64Url.decode(document['salt'] as String);
      final nonce = base64Url.decode(document['nonce'] as String);
      final ciphertext = base64Url.decode(document['ciphertext'] as String);
      final mac = Mac(base64Url.decode(document['mac'] as String));
      final key = await _kdf.deriveKeyFromPassword(
        password: secret,
        nonce: salt,
      );
      final clear = await _cipher.decrypt(
        SecretBox(ciphertext, nonce: nonce, mac: mac),
        secretKey: key,
      );
      final decoded = jsonDecode(utf8.decode(clear)) as Map<String, dynamic>;
      final payload = decoded['payload'];
      if (decoded['version'] != 1 || payload is! Map) {
        throw const FormatException(
          'The backup payload is corrupt or incompatible.',
        );
      }
      return ValidatedBackup(
        version: version ?? 1,
        payload: Map<String, Object?>.from(payload),
      );
    } on SecretBoxAuthenticationError {
      throw const FormatException(
        'The backup is corrupt or the secret is wrong.',
      );
    } on FormatException {
      rethrow;
    } catch (_) {
      throw const FormatException('The backup could not be validated.');
    }
  }

  Future<void> restoreConfirmed(ValidatedBackup backup) async {
    final payload = backup.payload;
    await database.transaction(() async {
      await database.delete(database.auditEntries).go();
      await database.delete(database.payoutAllocations).go();
      await database.delete(database.payouts).go();
      await database.delete(database.payments).go();
      await database.delete(database.dividendEntries).go();
      await database.delete(database.retailValuations).go();
      await database.delete(database.memberReliability).go();
      await database.delete(database.installmentDues).go();
      await database.delete(database.kittyCycles).go();
      await database.delete(database.slotHolders).go();
      await database.delete(database.kittySlots).go();
      await database.delete(database.kitties).go();
      await database.delete(database.members).go();

      for (final raw in (payload['members'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.members)
            .insert(
              MembersCompanion.insert(
                id: row['id'] as String,
                name: row['name'] as String,
                phone: Value(row['phone'] as String?),
                upiId: Value(row['upiId'] as String?),
                notes: Value(row['notes'] as String?),
                nominee: Value(row['nominee'] as String?),
                reference: Value(row['reference'] as String?),
                createdAt: row['createdAt'] as int,
              ),
            );
      }
      for (final raw in (payload['kitties'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.kitties)
            .insert(
              KittiesCompanion.insert(
                id: row['id'] as String,
                name: row['name'] as String,
                mode: row['mode'] as String,
                installmentPaise: row['installmentPaise'] as int,
                cycleCount: row['cycleCount'] as int,
                frequency: row['frequency'] as String,
                firstDueAt: row['firstDueAt'] as int,
                commissionBasisPoints: Value(
                  row['commissionBasisPoints'] as int?,
                ),
                dividendBasis: Value(row['dividendBasis'] as String?),
                dividendDisposition: Value(
                  row['dividendDisposition'] as String?,
                ),
                retailBonusKind: Value(row['retailBonusKind'] as String?),
                retailBonusValue: Value(row['retailBonusValue'] as int?),
                redemptionMode: Value(row['redemptionMode'] as String?),
                graceDays: Value(row['graceDays'] as int? ?? 0),
                lateFeeKind: Value(row['lateFeeKind'] as String?),
                lateFeePaise: Value(row['lateFeePaise'] as int?),
                lateFeeBasisPoints: Value(row['lateFeeBasisPoints'] as int?),
                status: Value(row['status'] as String? ?? 'active'),
                redeemedAt: Value(row['redeemedAt'] as int?),
                createdAt: row['createdAt'] as int,
              ),
            );
      }
      for (final raw in (payload['slots'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.kittySlots)
            .insert(
              KittySlotsCompanion.insert(
                id: row['id'] as String,
                kittyId: row['kittyId'] as String,
                slotNumber: row['slotNumber'] as int,
                isActive: Value(row['isActive'] as bool? ?? true),
              ),
            );
      }
      for (final raw in (payload['holders'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.slotHolders)
            .insert(
              SlotHoldersCompanion.insert(
                id: row['id'] as String,
                slotId: row['slotId'] as String,
                memberId: row['memberId'] as String,
                shareBasisPoints: row['shareBasisPoints'] as int,
              ),
            );
      }
      for (final raw in (payload['cycles'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.kittyCycles)
            .insert(
              KittyCyclesCompanion.insert(
                id: row['id'] as String,
                kittyId: row['kittyId'] as String,
                cycleNumber: row['cycleNumber'] as int,
                dueAt: row['dueAt'] as int,
                isFreeInstallment: Value(
                  row['isFreeInstallment'] as bool? ?? false,
                ),
                retailBonusPaise: Value(row['retailBonusPaise'] as int? ?? 0),
                winnerMemberId: Value(row['winnerMemberId'] as String?),
                winnerSlotId: Value(row['winnerSlotId'] as String?),
                bidDiscountPaise: Value(row['bidDiscountPaise'] as int?),
                commissionPaise: Value(row['commissionPaise'] as int?),
                payoutPaise: Value(row['payoutPaise'] as int?),
                payoutStatus: Value(
                  row['payoutStatus'] as String? ?? 'pending',
                ),
                payoutAt: Value(row['payoutAt'] as int?),
              ),
            );
      }
      for (final raw in (payload['dues'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.installmentDues)
            .insert(
              InstallmentDuesCompanion.insert(
                id: row['id'] as String,
                cycleId: row['cycleId'] as String,
                slotHolderId: row['slotHolderId'] as String,
                amountPaise: row['amountPaise'] as int,
                penaltyPaise: Value(row['penaltyPaise'] as int? ?? 0),
                dividendCreditPaise: Value(
                  row['dividendCreditPaise'] as int? ?? 0,
                ),
              ),
            );
      }
      for (final raw in (payload['payments'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.payments)
            .insert(
              PaymentsCompanion.insert(
                id: row['id'] as String,
                dueId: row['dueId'] as String,
                amountPaise: row['amountPaise'] as int,
                paidAt: row['paidAt'] as int,
                paymentMode: row['paymentMode'] as String,
                reference: Value(row['reference'] as String?),
                notes: Value(row['notes'] as String?),
                receiptUri: Value(row['receiptUri'] as String?),
              ),
            );
      }
      for (final raw in (payload['payouts'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.payouts)
            .insert(
              PayoutsCompanion.insert(
                id: row['id'] as String,
                cycleId: row['cycleId'] as String,
                amountPaise: row['amountPaise'] as int,
                paidAt: row['paidAt'] as int,
                paymentMode: row['paymentMode'] as String,
                status: Value(row['status'] as String? ?? 'paid'),
                receiptUri: Value(row['receiptUri'] as String?),
                signatureUri: Value(row['signatureUri'] as String?),
              ),
            );
      }
      for (final raw in (payload['allocations'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.payoutAllocations)
            .insert(
              PayoutAllocationsCompanion.insert(
                id: row['id'] as String,
                payoutId: row['payoutId'] as String,
                slotHolderId: row['slotHolderId'] as String,
                amountPaise: row['amountPaise'] as int,
              ),
            );
      }
      for (final raw in (payload['retailValuations'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.retailValuations)
            .insert(
              RetailValuationsCompanion.insert(
                id: row['id'] as String,
                cycleId: row['cycleId'] as String,
                slotId: row['slotId'] as String,
                goldRatePaisePerGram: Value(
                  row['goldRatePaisePerGram'] as int?,
                ),
                lockedWeightMilliGrams: Value(
                  row['lockedWeightMilliGrams'] as int?,
                ),
                cashValuePaise: Value(row['cashValuePaise'] as int?),
              ),
            );
      }
      for (final raw in (payload['dividendEntries'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.dividendEntries)
            .insert(
              DividendEntriesCompanion.insert(
                id: row['id'] as String,
                cycleId: row['cycleId'] as String,
                recipientType: row['recipientType'] as String,
                recipientId: row['recipientId'] as String,
                amountPaise: row['amountPaise'] as int,
                disposition: row['disposition'] as String,
                dueId: Value(row['dueId'] as String?),
              ),
            );
      }
      for (final raw in (payload['memberReliability'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.memberReliability)
            .insert(
              MemberReliabilityCompanion.insert(
                id: row['id'] as String,
                memberId: row['memberId'] as String,
                kittyId: Value(row['kittyId'] as String?),
                tag: row['tag'] as String,
                note: Value(row['note'] as String?),
                createdAt: row['createdAt'] as int,
              ),
            );
      }
      for (final raw in (payload['auditEntries'] as List? ?? const [])) {
        final row = Map<String, Object?>.from(raw as Map);
        await database
            .into(database.auditEntries)
            .insert(
              AuditEntriesCompanion.insert(
                id: row['id'] as String,
                entityType: row['entityType'] as String,
                entityId: row['entityId'] as String,
                action: row['action'] as String,
                payloadJson: row['payloadJson'] as String,
                createdAt: row['createdAt'] as int,
              ),
            );
      }
    });
  }
}
