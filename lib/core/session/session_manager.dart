import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/storage/token_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// حالة الجلسة لكل التطبيق: مسجّل دخول أو زائر، والدولة المختارة.
/// الراوتر بيسمع عليه، فأي تسجيل خروج (أو 401 من السيرفر) بيرجّع المستخدم لتسجيل الدخول تلقائياً.
class SessionManager extends ChangeNotifier {
  SessionManager(this._tokenStorage, this._prefs);

  final TokenStorage _tokenStorage;
  final SharedPreferencesWithCache _prefs;

  static const _countryKey = 'selected_country';

  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  bool get isGuest => !_isLoggedIn;

  /// دولة المستخدم. العملة والعلم بيمشوا معها بكل التطبيق.
  Country get country => Country.fromCode(_prefs.getString(_countryKey));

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
}
