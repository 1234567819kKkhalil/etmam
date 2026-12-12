import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/auth/data/models/otp_challenge_model.dart';
import 'package:etmam/features/auth/data/models/user_model.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';

typedef LoginResponse = ({String token, UserModel user});

abstract interface class AuthRemoteDataSource {
  /// بيبعت رمز تحقق لتسجيل الدخول.
  Future<OtpChallengeModel> requestLoginOtp({required String phone});

  /// إنشاء حساب برقم الجوال بس: بيبعت رمز تحقق.
  Future<OtpChallengeModel> register(RegisterParams params);

  Future<LoginResponse> verifyOtp({required String challengeId, required String code});

  Future<OtpChallengeModel> resendOtp(String challengeId);

  Future<OtpChallengeModel> requestPasswordReset({required String phone});

  /// بيرجع reset_token.
  Future<String> verifyPasswordResetCode({required String challengeId, required String code});

  Future<void> resetPassword({required String resetToken, required String newPassword});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<OtpChallengeModel> requestLoginOtp({required String phone}) async {
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.login, data: {'phone': phone});
    return OtpChallengeModel.fromJson(response.data ?? const {});
  }

  @override
  Future<OtpChallengeModel> register(RegisterParams params) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.register,
      data: {
        'account_type': params.accountType.apiValue,
        if (params.businessKind != null) 'business_kind': params.businessKind!.apiValue,
        'phone': params.fullPhone,
        'country_code': params.country.code,
      },
    );
    return OtpChallengeModel.fromJson(response.data ?? const {});
  }

  @override
  Future<LoginResponse> verifyOtp({required String challengeId, required String code}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.verifyOtp,
      data: {'challenge_id': challengeId, 'code': code},
    );
    return _parseSession(response.data);
  }

  @override
  Future<OtpChallengeModel> resendOtp(String challengeId) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.resendOtp,
      data: {'challenge_id': challengeId},
    );
    return OtpChallengeModel.fromJson(response.data ?? const {});
  }

  @override
  Future<OtpChallengeModel> requestPasswordReset({required String phone}) async {
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.forgotPassword, data: {'phone': phone});
    return OtpChallengeModel.fromJson(response.data ?? const {});
  }

  @override
  Future<String> verifyPasswordResetCode({required String challengeId, required String code}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.verifyResetCode,
      data: {'challenge_id': challengeId, 'code': code},
    );
    return (response.data ?? const {})['reset_token'] as String;
  }

  @override
  Future<void> resetPassword({required String resetToken, required String newPassword}) async {
    await _dio.post<void>(
      ApiEndpoints.resetPassword,
      data: {'reset_token': resetToken, 'password': newPassword, 'password_confirmation': newPassword},
    );
  }

  LoginResponse _parseSession(Map<String, dynamic>? data) {
    final body = data ?? const <String, dynamic>{};
    return (
      token: body['token'] as String,
      user: UserModel.fromJson(body['user'] as Map<String, dynamic>),
    );
  }
}
