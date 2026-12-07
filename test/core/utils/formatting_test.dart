import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/utils/time_ago.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CurrencyFormatter.compact (Figma quick picks)', () {
    test('formats thousands like the design', () {
      expect(CurrencyFormatter.compact(500), '500');
      expect(CurrencyFormatter.compact(1000), '1 ألف');
      expect(CurrencyFormatter.compact(5000), '5 آلاف');
      expect(CurrencyFormatter.compact(10000), '10 آلاف');
      expect(CurrencyFormatter.compact(20000), '20 ألف');
      expect(CurrencyFormatter.compact(100000), '100 ألف');
    });

    test('formats millions and ranges', () {
      expect(CurrencyFormatter.compact(1200000), '1.2 مليون');
      expect(CurrencyFormatter.compactRange(1200000, 1500000), '1.2 – 1.5 مليون');
    });
  });

  group('TimeAgo', () {
    final now = DateTime(2026, 12, 6, 20);

    test('uses Arabic dual forms', () {
      expect(TimeAgo.format(now.subtract(const Duration(hours: 2)), now: now), 'قبل ساعتين');
      expect(TimeAgo.format(now.subtract(const Duration(hours: 1)), now: now), 'قبل ساعة');
      expect(TimeAgo.format(now.subtract(const Duration(minutes: 5)), now: now), 'قبل 5 دقائق');
      expect(TimeAgo.format(now.subtract(const Duration(seconds: 20)), now: now), 'الآن');
    });

    test('countdown clock', () {
      expect(const Duration(hours: 2, minutes: 14, seconds: 36).clock, '02:14:36');
      expect(const Duration(seconds: -5).clock, '00:00:00');
    });
  });
}
