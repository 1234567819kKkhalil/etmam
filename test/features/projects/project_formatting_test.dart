import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ArabicDate (تفاصيل الإعلان)', () {
    test('formats the posting date and time like Figma', () {
      expect(ArabicDate.withTime(DateTime(2026, 11, 23, 16, 30)), '23 نوفمبر 2026 · 4:30 م');
      expect(ArabicDate.withTime(DateTime(2026, 11, 24, 9, 5)), '24 نوفمبر 2026 · 9:05 ص');
      expect(ArabicDate.time(DateTime(2026, 11, 24, 12)), '12:00 م');
      expect(ArabicDate.time(DateTime(2026, 11, 24, 0, 15)), '12:15 ص');
    });

    test('pads the day of license dates', () {
      expect(ArabicDate.padded(DateTime(2027, 2, 3)), '03 فبراير 2027');
    });
  });

  group('ProjectRent', () {
    test('counts the months left and the paid progress', () {
      final rent = ProjectRent(annualAmount: 120000, term: '6 سنوات', endsAt: DateTime(2027, 4, 30), paidMonths: 7);
      expect(rent.monthsLeft, 5);
      expect(rent.progress, closeTo(7 / 12, 1e-9));
    });
  });
}
