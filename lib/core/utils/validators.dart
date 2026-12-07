import 'package:etmam/core/constants/countries.dart';

/// فالديشن الحقول المشتركة.
abstract final class Validators {
  static String? required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'هذا الحقل مطلوب' : null;

  static String? fullName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'اكتب اسمك الكامل';
    if (v.length < 3) return 'الاسم قصير، اكتبه كامل';
    return null;
  }

  /// للدخول: أي رقم من 7 لـ 12 خانة.
  static String? phone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'أدخل رقم الجوال';
    if (!RegExp(r'^[0-9]{7,12}$').hasMatch(v)) return 'رقم الجوال غير صحيح';
    return null;
  }

  /// لإنشاء الحساب: لازم طول الرقم يطابق الدولة (الكويت 8، السعودية 9...).
  static String? Function(String?) phoneFor(Country country) => (value) {
    final v = value?.replaceAll(' ', '') ?? '';
    if (v.isEmpty) return 'أدخل رقم الجوال';
    if (!RegExp(r'^[0-9]+$').hasMatch(v) || v.length != country.phoneLength) {
      return 'رقم جوال ${country.nameAr} لازم يكون ${country.phoneLength} أرقام';
    }
    return null;
  };

  /// لتسجيل الدخول.
  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'أدخل كلمة المرور';
    if (v.length < 6) return 'كلمة المرور لازم تكون 6 خانات على الأقل';
    return null;
  }

  /// لكلمة مرور جديدة (إنشاء حساب، تغيير كلمة المرور): 8 أحرف على الأقل.
  static String? newPassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'أدخل كلمة المرور';
    if (v.length < 8) return 'كلمة المرور لازم تكون 8 أحرف على الأقل';
    return null;
  }

  static String? Function(T?) requiredSelection<T>(String message) =>
      (value) => value == null ? message : null;
}
