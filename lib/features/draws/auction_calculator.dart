import '../../core/domain/money.dart';
import '../kitties/kitty_model.dart';

class AuctionCalculation {
  const AuctionCalculation({
    required this.potPaise,
    required this.discountPaise,
    required this.commissionPaise,
    required this.payoutPaise,
    required this.dividendBasis,
    required this.dividendsPaise,
  });

  final int potPaise;
  final int discountPaise;
  final int commissionPaise;
  final int payoutPaise;
  final DividendBasis dividendBasis;
  final Map<String, int> dividendsPaise;

  int get totalDividendsPaise =>
      dividendsPaise.values.fold<int>(0, (total, amount) => total + amount);
}

AuctionCalculation calculateAuctionSettlement({
  required int installmentPaise,
  required int activeSlotCount,
  required int discountPaise,
  required int commissionBasisPoints,
  required DividendBasis dividendBasis,
  required List<String> recipientIds,
}) {
  if (installmentPaise <= 0) {
    throw ArgumentError.value(
      installmentPaise,
      'installmentPaise',
      'Must be positive.',
    );
  }
  if (activeSlotCount <= 0) {
    throw ArgumentError.value(
      activeSlotCount,
      'activeSlotCount',
      'At least one active slot is required.',
    );
  }
  if (commissionBasisPoints < 0 || commissionBasisPoints > 10000) {
    throw ArgumentError.value(
      commissionBasisPoints,
      'commissionBasisPoints',
      'Must be between 0% and 100%.',
    );
  }
  final potPaise = installmentPaise * activeSlotCount;
  if (discountPaise < 0 || discountPaise > potPaise) {
    throw ArgumentError.value(
      discountPaise,
      'discountPaise',
      'Discount must be between zero and the total pot.',
    );
  }
  if (recipientIds.isEmpty ||
      recipientIds.toSet().length != recipientIds.length) {
    throw ArgumentError('Dividend recipients must be non-empty and unique.');
  }

  final commissionPaise = potPaise * commissionBasisPoints ~/ 10000;
  final payoutPaise = potPaise - discountPaise - commissionPaise;
  if (payoutPaise < 0) {
    throw ArgumentError(
      'The discount and organizer commission cannot exceed the total pot.',
    );
  }

  final sortedRecipientIds = [...recipientIds]..sort();
  final baseDividend = discountPaise ~/ sortedRecipientIds.length;
  var remainingPaise = discountPaise % sortedRecipientIds.length;
  final dividends = <String, int>{};
  for (final recipientId in sortedRecipientIds) {
    dividends[recipientId] = baseDividend + (remainingPaise > 0 ? 1 : 0);
    if (remainingPaise > 0) remainingPaise--;
  }
  final calculation = AuctionCalculation(
    potPaise: potPaise,
    discountPaise: discountPaise,
    commissionPaise: commissionPaise,
    payoutPaise: payoutPaise,
    dividendBasis: dividendBasis,
    dividendsPaise: Map.unmodifiable(dividends),
  );
  if (calculation.totalDividendsPaise != discountPaise) {
    throw StateError('Auction dividends do not reconcile to the bid discount.');
  }
  return calculation;
}

String formatAuctionCalculation(AuctionCalculation calculation) {
  return 'Pot ${Money.fromPaise(calculation.potPaise).format()}, '
      'discount ${Money.fromPaise(calculation.discountPaise).format()}, '
      'commission ${Money.fromPaise(calculation.commissionPaise).format()}, '
      'payout ${Money.fromPaise(calculation.payoutPaise).format()}.';
}
