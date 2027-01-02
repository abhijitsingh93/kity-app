final class Money {
  const Money.fromPaise(this.paise);

  factory Money.fromRupees(int rupees) => Money.fromPaise(rupees * 100);

  final int paise;

  static int? parseRupees(String value) {
    final normalized = value.trim();
    if (!RegExp(r'^\d+(?:\.\d{1,2})?$').hasMatch(normalized)) return null;
    final parts = normalized.split('.');
    final rupees = int.tryParse(parts[0]);
    final paise = parts.length == 1
        ? 0
        : int.tryParse(parts[1].padRight(2, '0'));
    if (rupees == null || paise == null) return null;
    return rupees * 100 + paise;
  }

  static String formatForInput(int paise) {
    final absolutePaise = paise.abs();
    final rupees = absolutePaise ~/ 100;
    final fraction = absolutePaise % 100;
    final sign = paise < 0 ? '-' : '';
    if (fraction == 0) return '$sign$rupees';
    return '$sign$rupees.${fraction.toString().padLeft(2, '0')}';
  }

  String format({String symbol = '₹'}) {
    final absolutePaise = paise.abs();
    final rupees = absolutePaise ~/ 100;
    final fraction = absolutePaise % 100;
    final sign = paise < 0 ? '-' : '';
    final formattedRupees = _formatIndianGrouping(rupees);

    if (fraction == 0) {
      return '$sign$symbol$formattedRupees';
    }
    return '$sign$symbol$formattedRupees.${fraction.toString().padLeft(2, '0')}';
  }

  static String _formatIndianGrouping(int value) {
    final digits = value.toString();
    if (digits.length <= 3) {
      return digits;
    }

    final lastThree = digits.substring(digits.length - 3);
    final leading = digits.substring(0, digits.length - 3);
    final groups = <String>[];
    var end = leading.length;
    while (end > 0) {
      final start = end > 2 ? end - 2 : 0;
      groups.insert(0, leading.substring(start, end));
      end = start;
    }
    return '${groups.join(',')},$lastThree';
  }
}
