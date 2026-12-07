import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/auth/domain/entities/business_register_params.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';
import 'package:fpdart/fpdart.dart';

/// العقد اللي الشاشات بتتعامل معه. ما بيعرف إشي عن Dio ولا السيرفر.
abstract interface class AuthRepository {
  ResultFuture<User> login({required String phone, required String password});

  /// بائع / مشتري أو تمويل مالي: بيرجع المستخدم مسجّل دخول على طول.
  ResultFuture<User> register(RegisterParams params);

  /// وكالة، موزّع، منتجات، مصنع: بيرجع طلب رمز تحقق.
  ResultFuture<OtpChallenge> registerBusiness(BusinessRegisterParams params);

  /// تأكيد الرمز: إذا صح بيسجّل الدخول.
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
