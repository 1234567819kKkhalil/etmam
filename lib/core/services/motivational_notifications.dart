import 'dart:async';
import 'dart:developer';

import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// إشعار تحفيزي من منصة إتمام كل [interval] (10 دقائق)، والرسالة بتتبدّل كل مرة.
///
/// الإشعارات محلية (من الجهاز نفسه، بدون سيرفر): مع كل فتحة للتطبيق بنلغي القديم وبنجدول
/// [_batch] إشعار جايين ورا بعض، فبتضل توصل حتى لو التطبيق مسكّر.
class MotivationalNotifications {
  MotivationalNotifications({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;

  static const Duration interval = Duration(minutes: 10);

  /// كم إشعار منجدول قدام (8 ساعات). آيفون بيسمح بـ 64 إشعار مجدول كحد أقصى.
  static const int _batch = 48;

  /// أرقام الإشعارات التحفيزية (عشان ما نلغي غيرها).
  static const int _firstId = 7000;

  static const String _channelId = 'etmam_motivation';

  bool _ready = false;

  /// بتنادى مرة وحدة من main. أي خطأ (منصة ما بتدعم، رفض الإذن) ما بيوقف التطبيق.
  Future<void> start({required String languageCode}) async {
    if (kIsWeb) return;
    try {
      await _init();
      await _requestPermission();
      await _reschedule(lookupAppLocalizations(Locale(languageCode)));
    } on Object catch (error, stackTrace) {
      log('motivational notifications failed', name: 'Notifications', error: error, stackTrace: stackTrace);
    }
  }

  /// بيوقف كل الإشعارات التحفيزية المجدولة.
  Future<void> stop() async {
    if (!_ready) return;
    for (var i = 0; i < _batch; i++) {
      await _plugin.cancel(id: _firstId + i);
    }
  }

  Future<void> _init() async {
    if (_ready) return;
    tz_data.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  Future<void> _requestPermission() async {
    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<void> _reschedule(AppLocalizations l10n) async {
    await stop();
    final messages = motivationalMessages(l10n);
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        l10n.motivationalChannelName,
        channelDescription: l10n.motivationalChannelDescription,
      ),
      iOS: const DarwinNotificationDetails(),
    );
    final now = tz.TZDateTime.now(tz.UTC);
    // بنبلّش من رسالة مختلفة كل مرة (حسب الوقت) عشان ما يشوف نفس الترتيب دايماً
    final offset = now.minute % messages.length;
    for (var i = 0; i < _batch; i++) {
      await _plugin.zonedSchedule(
        id: _firstId + i,
        scheduledDate: now.add(interval * (i + 1)),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: l10n.motivationalTitle,
        body: messages[(offset + i) % messages.length],
      );
    }
  }

  /// الرسائل التحفيزية بالترتيب.
  @visibleForTesting
  static List<String> motivationalMessages(AppLocalizations l10n) => [
    l10n.motivationalMessage1,
    l10n.motivationalMessage2,
    l10n.motivationalMessage3,
    l10n.motivationalMessage4,
    l10n.motivationalMessage5,
    l10n.motivationalMessage6,
    l10n.motivationalMessage7,
    l10n.motivationalMessage8,
  ];
}
