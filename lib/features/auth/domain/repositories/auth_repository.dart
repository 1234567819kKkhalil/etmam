import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';
import 'package:fpdart/fpdart.dart';

/// العقد اللي الشاشات بتتعامل معه. ما بيعرف إشي عن Dio ولا السيرفر.
/// الدخول وإنشاء الحساب برقم الجوال ورمز التحقق بس (بدون كلمة مرور).
abstract interface class AuthRepository {
  /// تسجيل الدخول: بيبعت رمز تحقق على الجوال ([phone] بمفتاح الدولة: +966551234567).
  ResultFuture<OtpChallenge> requestLoginOtp({required String phone});

  /// إنشاء حساب لأي نوع (بائع / مشتري، تمويل، وكالة، موزّع، منتجات، مصنع): بيرجع طلب رمز تحقق.
  ResultFuture<OtpChallenge> register(RegisterParams params);

  /// تأكيد الرمز (دخول أو إنشاء حساب): إذا صح بيسجّل الدخول.
  ResultFuture<User> verifyOtp({required String challengeId, required String code});

  ResultFuture<OtpChallenge> resendOtp(String challengeId);

  // ---------- نسيت كلمة المرور ----------

  /// بيبعت رمز تحقق على الجوال ([phone] بمفتاح الدولة: +966551234567).
  ResultFuture<OtpChallenge> requestPasswordReset({required String phone});

  /// بيأكد الرمز وبيرجع توكن مؤقت لتغيير كلمة المرور.
  ResultFuture<String> verifyPasswordResetCode({required String challengeId, required String code});

  ResultFuture<Unit> resetPassword({required String resetToken, required String newPassword});

  Future<void> logout();
}
