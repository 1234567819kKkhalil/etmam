/// إعدادات البيئة (تطوير / إنتاج) بتنمرّر وقت التشغيل:
/// flutter run --dart-define=FLAVOR=prod --dart-define=API_BASE_URL=https://api.etmam.app/v1
abstract final class Env {
  static const String flavor = String.fromEnvironment('FLAVOR', defaultValue: 'dev');

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.etmam.app/v1',
  );

  /// رابط الموقع للمشاركة (روابط الإعلانات).
  static const String webBaseUrl = String.fromEnvironment('WEB_BASE_URL', defaultValue: 'https://etmam.app');

  static bool get isProd => flavor == 'prod';

  /// بيانات تجريبية (زي فيجما) لحد ما يجهز الـ API. أول ما يجهز:
  /// flutter run --dart-define=FAKE_DATA=false (أو غيّر الـ defaultValue لـ false).
  static const bool useFakeData = bool.fromEnvironment('FAKE_DATA', defaultValue: true);
}
