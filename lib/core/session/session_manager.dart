import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/storage/token_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// مظهر التطبيق (ST09).
enum AppearanceMode { light, dark, system }

/// حالة الجلسة لكل التطبيق: مسجّل دخول أو زائر، والدولة المختارة.
/// الراوتر بيسمع عليه، فأي تسجيل خروج (أو 401 من السيرفر) بيرجّع المستخدم لتسجيل الدخول تلقائياً.
class SessionManager extends ChangeNotifier {
  SessionManager(this._tokenStorage, this._prefs);

  final TokenStorage _tokenStorage;
  final SharedPreferencesWithCache _prefs;

  static const _countryKey = 'selected_country';
  static const _languageKey = 'app_language';
  static const _appearanceKey = 'app_appearance';

  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  bool get isGuest => !_isLoggedIn;

  /// دولة المستخدم. العملة والعلم بيمشوا معها بكل التطبيق.
  Country get country => Country.fromCode(_prefs.getString(_countryKey));

  /// لغة التطبيق (ST07): ar أو en.
  String get languageCode => _prefs.getString(_languageKey) ?? 'ar';

  /// ST09.
  AppearanceMode get appearance => AppearanceMode.values.firstWhere(
    (mode) => mode.name == _prefs.getString(_appearanceKey),
    orElse: () => AppearanceMode.light,
  );

  Future<void> init() async {
    _isLoggedIn = await _tokenStorage.hasToken;
  }

  Future<void> onLoggedIn(String token) async {
    await _tokenStorage.save(token);
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await _tokenStorage.clear();
    if (!_isLoggedIn) return;
    _isLoggedIn = false;
    notifyListeners();
  }

  Future<void> setCountry(Country country) async {
    await _prefs.setString(_countryKey, country.code);
    notifyListeners();
  }

  Future<void> setLanguage(String code) async {
    await _prefs.setString(_languageKey, code);
    notifyListeners();
  }

  Future<void> setAppearance(AppearanceMode mode) async {
    await _prefs.setString(_appearanceKey, mode.name);
    notifyListeners();
  }
}
