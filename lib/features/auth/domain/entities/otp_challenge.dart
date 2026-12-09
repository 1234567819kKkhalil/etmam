import 'package:equatable/equatable.dart';

/// طلب رمز تحقق اتبعت للمستخدم.
class OtpChallenge extends Equatable {
  const OtpChallenge({
    required this.id,
    required this.phoneLastDigits,
    this.resendAfterSeconds = 60,
    this.codeLength = 4,
  });

  final String id;

  /// آخر 4 أرقام من الجوال («المنتهي بـ 4567»).
  final String phoneLastDigits;
  final int resendAfterSeconds;
  final int codeLength;

  @override
  List<Object?> get props => [id, phoneLastDigits, resendAfterSeconds, codeLength];
}
