import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';

class OtpChallengeModel extends OtpChallenge {
  const OtpChallengeModel({
    required super.id,
    required super.phoneLastDigits,
    super.resendAfterSeconds,
    super.codeLength,
  });

  factory OtpChallengeModel.fromJson(Map<String, dynamic> json) => OtpChallengeModel(
    id: json['challenge_id'].toString(),
    phoneLastDigits: json['phone_last_digits'] as String? ?? '',
    resendAfterSeconds: json['resend_after'] as int? ?? 60,
    codeLength: json['code_length'] as int? ?? 4,
  );
}
