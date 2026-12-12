import '../../core/domain/cycle_schedule.dart';

enum KittyMode { luckyDraw, auction, retailGold }

enum DividendBasis { members, slots }

enum DividendDisposition { nextInstallment, separateDistribution }

enum RetailBonusKind { freeInstallment, bonusPercent, bonusAmount }

enum RedemptionMode { cashValue, goldWeight }

class KittyRecord {
  const KittyRecord({
    required this.id,
    required this.name,
    required this.mode,
    required this.installmentPaise,
    required this.cycleCount,
    required this.frequency,
    required this.firstDueDate,
    required this.graceDays,
    required this.createdAt,
    this.status = 'active',
    this.redeemedAt,
    this.commissionBasisPoints,
    this.dividendBasis,
    this.dividendDisposition,
    this.retailBonusKind,
    this.retailBonusValue,
    this.redemptionMode,
    this.lateFeeKind,
    this.lateFeePaise,
    this.lateFeeBasisPoints,
  });

  final String id;
  final String name;
  final KittyMode mode;
  final int installmentPaise;
  final int cycleCount;
  final CycleFrequency frequency;
  final DateTime firstDueDate;
  final int graceDays;
  final DateTime createdAt;
  final String status;
  final DateTime? redeemedAt;
  final int? commissionBasisPoints;
  final DividendBasis? dividendBasis;
  final DividendDisposition? dividendDisposition;
  final RetailBonusKind? retailBonusKind;
  final int? retailBonusValue;
  final RedemptionMode? redemptionMode;
  final String? lateFeeKind;
  final int? lateFeePaise;
  final int? lateFeeBasisPoints;

  String? validate() {
    if (name.trim().isEmpty) {
      return 'Enter a kitty name.';
    }
    if (installmentPaise <= 0) {
      return 'Installment amount must be greater than zero.';
    }
    if (cycleCount < 1) {
      return 'Cycle count must be at least one.';
    }
    if (graceDays < 0) {
      return 'Grace period cannot be negative.';
    }
    if (lateFeeKind == null) {
      if (lateFeePaise != null || lateFeeBasisPoints != null) {
        return 'Choose a late fee rule for the configured fee.';
      }
    } else if (lateFeeKind == 'fixed') {
      if (lateFeePaise == null ||
          lateFeePaise! < 0 ||
          lateFeeBasisPoints != null) {
        return 'Enter a valid fixed late fee.';
      }
    } else if (lateFeeKind == 'percentage') {
      if (lateFeeBasisPoints == null ||
          lateFeeBasisPoints! < 0 ||
          lateFeeBasisPoints! > 10000 ||
          lateFeePaise != null) {
        return 'Enter a late fee percentage from 0 to 100.';
      }
    } else {
      return 'Choose a supported late fee rule.';
    }
    final commission = commissionBasisPoints;
    if (commission != null && (commission < 0 || commission > 10000)) {
      return 'Commission must be between 0% and 100%.';
    }
    if (mode == KittyMode.auction &&
        (dividendBasis == null || dividendDisposition == null)) {
      return 'Choose the auction dividend basis and disposition.';
    }
    if (mode == KittyMode.retailGold &&
        (retailBonusKind == null || redemptionMode == null)) {
      return 'Choose the retail bonus and redemption value settings.';
    }
    final bonusValue = retailBonusValue;
    if (bonusValue != null && bonusValue < 0) {
      return 'Retail bonus cannot be negative.';
    }
    if (retailBonusKind == RetailBonusKind.bonusPercent &&
        bonusValue != null &&
        bonusValue > 10000) {
      return 'Retail bonus percentage cannot exceed 100%.';
    }
    return null;
  }
}
