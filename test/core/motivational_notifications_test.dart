import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/services/motivational_notifications.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('motivational notifications rotate 8 different messages every 10 minutes', () {
    expect(MotivationalNotifications.interval, const Duration(minutes: 10));
    for (final code in ['ar', 'en']) {
      final messages = MotivationalNotifications.motivationalMessages(lookupAppLocalizations(Locale(code)));
      expect(messages, hasLength(8));
      expect(messages.toSet(), hasLength(8));
      expect(messages.every((message) => message.trim().isNotEmpty), isTrue);
    }
  });
}
