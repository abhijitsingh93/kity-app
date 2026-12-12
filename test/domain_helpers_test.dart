import 'package:flutter_test/flutter_test.dart';
import 'package:kitty_manager/core/domain/cycle_schedule.dart';
import 'package:kitty_manager/core/domain/money.dart';

void main() {
  group('Money formatting', () {
    test('uses Indian grouping for rupee amounts', () {
      expect(Money.fromPaise(10000000).format(), '₹1,00,000');
      expect(Money.fromPaise(12345678).format(), '₹1,23,456.78');
    });

    test('retains paise and handles negative amounts', () {
      expect(Money.fromPaise(105).format(), '₹1.05');
      expect(Money.fromPaise(-10000000).format(), '-₹1,00,000');
    });
  });

  group('Cycle schedules', () {
    test('keeps monthly dates anchored to the original day', () {
      final dates = generateCycleDates(
        firstDueDate: DateTime(2026, 1, 31),
        cycleCount: 3,
        frequency: CycleFrequency.monthly,
      );

      expect(dates, [
        DateTime(2026, 1, 31),
        DateTime(2026, 2, 28),
        DateTime(2026, 3, 31),
      ]);
    });

    test('generates weekly and bi-weekly dates', () {
      final firstDate = DateTime(2026, 1, 1);
      expect(
        generateCycleDates(
          firstDueDate: firstDate,
          cycleCount: 3,
          frequency: CycleFrequency.weekly,
        ),
        [firstDate, DateTime(2026, 1, 8), DateTime(2026, 1, 15)],
      );
      expect(
        generateCycleDates(
          firstDueDate: firstDate,
          cycleCount: 3,
          frequency: CycleFrequency.biWeekly,
        ),
        [firstDate, DateTime(2026, 1, 15), DateTime(2026, 1, 29)],
      );
    });

    test('rejects a non-positive cycle count', () {
      expect(
        () => generateCycleDates(
          firstDueDate: DateTime(2026),
          cycleCount: 0,
          frequency: CycleFrequency.weekly,
        ),
        throwsArgumentError,
      );
    });
  });
}
