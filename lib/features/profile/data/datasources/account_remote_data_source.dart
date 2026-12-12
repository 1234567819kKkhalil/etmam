import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/auth/data/models/otp_challenge_model.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/profile/data/models/account_models.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/business_profile.dart';

abstract interface class AccountRemoteDataSource {
  Future<MyAccount> getAccount();

  Future<MyAccount> updateProfile(ProfileUpdate update);

  Future<OtpChallenge> requestPhoneChange(String phone);

  Future<MyAccount> confirmPhoneChange({required String challengeId, required String code});

  Future<void> changePassword({required String current, required String password});

  Future<SecuritySettings> getSecurity();

  Future<SecuritySettings> setTwoFactor({required bool enabled});

  Future<SecuritySettings> setBiometric({required bool enabled});

  Future<SecuritySettings> signOutDevice(String deviceId);

  Future<MyAccount> updateName(String name);

  Future<AccountVerification> submitProfileDetails(ProfileUpdate details);

  Future<AccountVerification> submitBusinessProfile(BusinessProfile profile);

  Future<AccountVerification> submitIdentity(IdentitySubmission submission);

  Future<AccountVerification> submitSelfie(String path);

  Future<NotificationSettings> getNotificationSettings();

  Future<NotificationSettings> setNotification(NotificationSetting setting, {required bool enabled});

  Future<void> logout();

  Future<void> deleteAccount({String? reason});
}

class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  AccountRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  Map<String, dynamic> _data(Response<Map<String, dynamic>> response) => AccountModels.data(response.data);

  @override
  Future<MyAccount> getAccount() async =>
      AccountModels.account(_data(await _dio.get<Map<String, dynamic>>(ApiEndpoints.me)));

  @override
  Future<MyAccount> updateProfile(ProfileUpdate update) async {
    final avatar = update.avatarPath;
    final form = FormData.fromMap({
      'name': update.name,
      'country': update.country.code,
      'city': update.city,
      'bio': update.bio,
      if (avatar != null) 'avatar': await MultipartFile.fromFile(avatar),
    });
    return AccountModels.account(_data(await _dio.post<Map<String, dynamic>>(ApiEndpoints.me, data: form)));
  }

  @override
  Future<OtpChallenge> requestPhoneChange(String phone) async {
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.mePhone, data: {'phone': phone});
    return OtpChallengeModel.fromJson(_data(response));
  }

  @override
  Future<MyAccount> confirmPhoneChange({required String challengeId, required String code}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.mePhoneConfirm,
      data: {'challenge_id': challengeId, 'code': code},
    );
    return AccountModels.account(_data(response));
  }

  @override
  Future<void> changePassword({required String current, required String password}) => _dio.post<void>(
    ApiEndpoints.mePassword,
    data: {'current_password': current, 'password': password},
  );

  @override
  Future<SecuritySettings> getSecurity() async =>
      AccountModels.security(_data(await _dio.get<Map<String, dynamic>>(ApiEndpoints.meSecurity)));

  Future<SecuritySettings> _patchSecurity(Map<String, dynamic> body) async =>
      AccountModels.security(_data(await _dio.patch<Map<String, dynamic>>(ApiEndpoints.meSecurity, data: body)));

  @override
  Future<SecuritySettings> setTwoFactor({required bool enabled}) => _patchSecurity({'two_factor': enabled});

  @override
  Future<SecuritySettings> setBiometric({required bool enabled}) => _patchSecurity({'biometric': enabled});

  @override
  Future<SecuritySettings> signOutDevice(String deviceId) async =>
      AccountModels.security(_data(await _dio.delete<Map<String, dynamic>>(ApiEndpoints.meDevice(deviceId))));

  @override
  Future<MyAccount> updateName(String name) async {
    final response = await _dio.patch<Map<String, dynamic>>(ApiEndpoints.meName, data: {'name': name});
    return AccountModels.account(_data(response));
  }

  @override
  Future<AccountVerification> submitProfileDetails(ProfileUpdate details) async {
    final avatar = details.avatarPath;
    final form = FormData.fromMap({
      'name': details.name,
      'country': details.country.code,
      'city': details.city,
      'bio': details.bio,
      if (avatar != null) 'avatar': await MultipartFile.fromFile(avatar),
    });
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.meVerificationProfile, data: form);
    return AccountModels.verification(_data(response));
  }

  @override
  Future<AccountVerification> submitBusinessProfile(BusinessProfile profile) async {
    final form = FormData.fromMap({
      'business_kind': profile.kind.apiValue,
      'full_name': profile.fullName,
      'role': profile.roleId,
      'company_name': profile.companyName,
      'hq_country_code': profile.hqCountry.code,
      'hq_city': profile.hqCity,
      'sector_ids': profile.sectorIds,
      'skip_verification': profile.skipVerification,
      if (profile.brandName != null && profile.brandName!.isNotEmpty) 'brand_name': profile.brandName,
      if (profile.establishedYear != null) 'established_year': profile.establishedYear,
      if (profile.coverageIds.isNotEmpty) 'coverage_ids': profile.coverageIds,
      if (profile.supplierTypeId != null) 'supplier_type': profile.supplierTypeId,
      if (profile.shippingIds.isNotEmpty) 'shipping_scopes': profile.shippingIds,
      if (profile.fleetSize != null) 'fleet_size': profile.fleetSize,
      if (profile.pointsOfSale != null) 'points_of_sale': profile.pointsOfSale,
      if (profile.channelIds.isNotEmpty) 'channels': profile.channelIds,
      if (!profile.skipVerification && profile.crNumber != null) 'cr_number': profile.crNumber,
      if (profile.avatarPath != null) 'avatar': await MultipartFile.fromFile(profile.avatarPath!),
      if (profile.logoPath != null) 'logo': await MultipartFile.fromFile(profile.logoPath!),
      if (!profile.skipVerification && profile.crFilePath != null)
        'cr_file': await MultipartFile.fromFile(profile.crFilePath!),
    }, ListFormat.multiCompatible);
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.meVerificationBusiness, data: form);
    return AccountModels.verification(_data(response));
  }

  @override
  Future<AccountVerification> submitIdentity(IdentitySubmission submission) async {
    final form = FormData.fromMap({
      'type': submission.type.apiValue,
      'number': submission.number,
      'front': await MultipartFile.fromFile(submission.frontPath),
      'back': await MultipartFile.fromFile(submission.backPath),
    });
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.meVerificationIdentity, data: form);
    return AccountModels.verification(_data(response));
  }

  @override
  Future<AccountVerification> submitSelfie(String path) async {
    final form = FormData.fromMap({'selfie': await MultipartFile.fromFile(path)});
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.meVerificationSelfie, data: form);
    return AccountModels.verification(_data(response));
  }

  @override
  Future<NotificationSettings> getNotificationSettings() async =>
      AccountModels.notifications(_data(await _dio.get<Map<String, dynamic>>(ApiEndpoints.meNotificationSettings)));

  @override
  Future<NotificationSettings> setNotification(NotificationSetting setting, {required bool enabled}) async {
    final response = await _dio.patch<Map<String, dynamic>>(
      ApiEndpoints.meNotificationSettings,
      data: {setting.apiValue: enabled},
    );
    return AccountModels.notifications(_data(response));
  }

  @override
  Future<void> logout() => _dio.post<void>(ApiEndpoints.logout);

  @override
  Future<void> deleteAccount({String? reason}) => _dio.delete<void>(ApiEndpoints.meDelete, data: {'reason': ?reason});
}
