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
  static const _businessKindKey = 'business_kind';
  static const _businessNameKey = 'business_name';
  static const _nationalityKey = 'nationality';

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

  /// نوع الحساب التجاري (`BusinessKind.apiValue`): وكالة، موزّع، منتجات، أو مصنع.
  /// null = مشتري وبائع (أو زائر). منه بتطلع شارة الرئيسية وتاب «إعلانات الوكالة» وكرت «أضف إعلانك».
  String? get businessKind => _isLoggedIn ? _prefs.getString(_businessKindKey) : null;

  /// اسم الشركة / المؤسسة اللي بيطلع بشارة الرئيسية («مؤسسة رواسي للتجارة»).
  String? get businessName => _isLoggedIn ? _prefs.getString(_businessNameKey) : null;

  /// جنسية الحساب (دولة رقم الجوال اللي سجّل فيه). منها بتطلع بانرات الرئيسية:
  /// السعودي بيشوف عقارات وسيارات ومشاريع السعودية، والكويتي تبع الكويت.
  /// null للزائر (بيشوف بانرات الدولة اللي مختارها).
  Country? get nationality {
    final code = _isLoggedIn ? _prefs.getString(_nationalityKey) : null;
    return code == null ? null : Country.fromCode(code);
  }

  Future<void> init() async {
    _isLoggedIn = await _tokenStorage.hasToken;
  }

  Future<void> onLoggedIn(String token) async {
    await _tokenStorage.save(token);
    _isLoggedIn = true;
    notifyListeners();
  }

  /// بعد رمز التحقق: بيحفظ كل بيانات الجلسة وبعدين بيبلّغ مرة وحدة بس.
  /// (كل إشعار بيعيد بناء التطبيق والراوتر، وكانوا 3 إشعارات ورا بعض والشاشة بتنتقل للرئيسية)
  Future<void> completeLogin({
    required String token,
    required Country nationality,
    String? businessKind,
    String? businessName,
  }) async {
    await _tokenStorage.save(token);
    if (businessKind == null) {
      await _prefs.remove(_businessKindKey);
      await _prefs.remove(_businessNameKey);
    } else {
      await _prefs.setString(_businessKindKey, businessKind);
      await _prefs.setString(_businessNameKey, businessName ?? '');
    }
    await _prefs.setString(_nationalityKey, nationality.code);
    _isLoggedIn = true;
    notifyListeners();
  }

  /// بعد تسجيل الدخول أو التحقق: الحساب التجاري (أو null لمسحه).
  Future<void> setBusinessAccount({String? kind, String? name}) async {
    if (kind == null) {
      await _prefs.remove(_businessKindKey);
      await _prefs.remove(_businessNameKey);
    } else {
      await _prefs.setString(_businessKindKey, kind);
      await _prefs.setString(_businessNameKey, name ?? '');
    }
    notifyListeners();
  }

  /// بعد تسجيل الدخول أو التحقق.
  Future<void> setNationality(Country country) async {
    await _prefs.setString(_nationalityKey, country.code);
    notifyListeners();
  }

  Future<void> logout() async {
    await _tokenStorage.clear();
    await _prefs.remove(_businessKindKey);
    await _prefs.remove(_businessNameKey);
    await _prefs.remove(_nationalityKey);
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
