import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/auth/data/models/otp_challenge_model.dart';
import 'package:etmam/features/auth/data/models/user_model.dart';
import 'package:etmam/features/auth/domain/entities/business_register_params.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';

typedef LoginResponse = ({String token, UserModel user});

abstract interface class AuthRemoteDataSource {
  Future<LoginResponse> login({required String phone, required String password});

  Future<LoginResponse> register(RegisterParams params);

  Future<OtpChallengeModel> registerBusiness(BusinessRegisterParams params);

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
  Future<LoginResponse> login({required String phone, required String password}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.login,
      data: {'phone': phone, 'password': password},
    );
    return _parseSession(response.data);
  }

  @override
  Future<LoginResponse> register(RegisterParams params) async {
    final form = FormData.fromMap({
      'account_type': params.accountType.apiValue,
      'full_name': params.fullName,
      'phone': params.fullPhone,
      'country_code': params.country.code,
      'city': params.city,
      'password': params.password,
      if (params.bio != null && params.bio!.isNotEmpty) 'bio': params.bio,
      if (params.avatarPath != null) 'avatar': await MultipartFile.fromFile(params.avatarPath!),
    });
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.register, data: form);
    return _parseSession(response.data);
  }

  @override
  Future<OtpChallengeModel> registerBusiness(BusinessRegisterParams params) async {
    final form = FormData.fromMap(
      {
        'business_kind': params.kind.apiValue,
        'full_name': params.fullName,
        'role': params.roleId,
        'phone': params.fullPhone,
        'password': params.password,
        'company_name': params.companyName,
        'hq_country_code': params.hqCountry.code,
        'hq_city': params.hqCity,
        'sector_ids': params.sectorIds,
        'skip_verification': params.skipVerification,
        if (params.brandName != null && params.brandName!.isNotEmpty) 'brand_name': params.brandName,
        if (params.establishedYear != null) 'established_year': params.establishedYear,
        if (params.coverageIds.isNotEmpty) 'coverage_ids': params.coverageIds,
        if (params.supplierTypeId != null) 'supplier_type': params.supplierTypeId,
        if (params.shippingIds.isNotEmpty) 'shipping_scopes': params.shippingIds,
        if (params.fleetSize != null) 'fleet_size': params.fleetSize,
        if (params.pointsOfSale != null) 'points_of_sale': params.pointsOfSale,
        if (params.channelIds.isNotEmpty) 'channels': params.channelIds,
        if (!params.skipVerification && params.crNumber != null) 'cr_number': params.crNumber,
        if (params.avatarPath != null) 'avatar': await MultipartFile.fromFile(params.avatarPath!),
        if (params.logoPath != null) 'logo': await MultipartFile.fromFile(params.logoPath!),
        if (!params.skipVerification && params.crFilePath != null)
          'cr_file': await MultipartFile.fromFile(params.crFilePath!),
      },
      ListFormat.multiCompatible,
    );
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.registerBusiness, data: form);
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
