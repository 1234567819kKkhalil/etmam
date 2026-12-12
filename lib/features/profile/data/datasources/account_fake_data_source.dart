import 'package:dio/dio.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/profile/data/datasources/account_remote_data_source.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/business_profile.dart';

/// «حسابي» بنفس بيانات فيجما (خالد العنزي) لحد ما يجهز الـ API.
/// كل التعديلات بتنحفظ هون طول ما التطبيق شغّال.
/// الرمز الصحيح بالوضع الوهمي: 1234، وكلمة المرور الحالية: أي شي 8 أحرف أو أكثر.
class AccountFakeDataSource implements AccountRemoteDataSource {
  AccountFakeDataSource({DateTime Function()? clock, this._latency = const Duration(milliseconds: 450)})
    : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final Duration _latency;

  /// الرمز اللي بيقبله الوضع الوهمي.
  static const String demoCode = '1234';

  Future<void> _wait() => Future<void>.delayed(_latency);

  /// رد 422 برسالة (مثل السيرفر) عشان تطلع للمستخدم.
  Never _reject(String path, String message) {
    final request = RequestOptions(path: path);
    throw DioException(
      requestOptions: request,
      type: DioExceptionType.badResponse,
      response: Response(requestOptions: request, statusCode: 422, data: {'message': message}),
    );
  }

  MyAccount _account = const MyAccount(
    id: 'u-100',
    name: 'خالد العنزي',
    phone: '+966551234567',
    country: Country.saudi,
    city: 'الرياض',
    bio: 'مستثمر بمجال المطاعم والكوفيهات، بدور على فرص تقبيل بالرياض وجدة.',
    avatarUrl: DemoImages.avatarKhaled,
    // حساب فيجما معبّى بياناته من قبل
    verification: AccountVerification(profile: VerificationState.verified),
    favoritesCount: 8,
    myAdsCount: 6,
    myBidsCount: 6,
    followingCount: 6,
    unreadMessages: 3,
  );

  late SecuritySettings _security = SecuritySettings(
    twoFactor: true,
    biometric: true,
    devices: [
      LoggedDevice(id: 'd-1', name: 'iPhone 15 Pro', location: 'الرياض', lastActiveAt: _clock(), isCurrent: true),
      LoggedDevice(
        id: 'd-2',
        name: 'Chrome · Windows',
        lastActiveAt: _clock().subtract(const Duration(days: 3)),
        isMobile: false,
      ),
    ],
  );

  NotificationSettings _notifications = const NotificationSettings(
    values: {
      NotificationSetting.auction: true,
      NotificationSetting.messages: true,
      NotificationSetting.following: true,
      NotificationSetting.myAds: true,
      NotificationSetting.sms: true,
      NotificationSetting.whatsapp: true,
    },
    mutedSellers: 2,
    followingCount: 6,
  );

  String? _pendingPhone;

  @override
  Future<MyAccount> getAccount() async {
    await _wait();
    return _account;
  }

  @override
  Future<MyAccount> updateProfile(ProfileUpdate update) async {
    await _wait();
    return _account = _account.copyWith(
      name: update.name,
      country: update.country,
      city: update.city,
      bio: update.bio,
      avatarUrl: update.avatarPath,
    );
  }

  @override
  Future<OtpChallenge> requestPhoneChange(String phone) async {
    await _wait();
    if (phone == _account.phone) _reject(ApiEndpoints.mePhone, 'هاد نفس رقمك الحالي');
    _pendingPhone = phone;
    return OtpChallenge(id: 'phone-${_clock().millisecondsSinceEpoch}', phoneLastDigits: phone.substring(phone.length - 4));
  }

  @override
  Future<MyAccount> confirmPhoneChange({required String challengeId, required String code}) async {
    await _wait();
    final phone = _pendingPhone;
    if (phone == null) _reject(ApiEndpoints.mePhoneConfirm, 'انتهت صلاحية الرمز، اطلب رمز جديد');
    if (code != demoCode) _reject(ApiEndpoints.mePhoneConfirm, 'الرمز غلط، تأكد منه وجرّب كمان مرة');
    _pendingPhone = null;
    return _account = _account.copyWith(phone: phone);
  }

  @override
  Future<void> changePassword({required String current, required String password}) async {
    await _wait();
    if (current.length < 8) _reject(ApiEndpoints.mePassword, 'كلمة المرور الحالية غلط');
    if (current == password) _reject(ApiEndpoints.mePassword, 'اختار كلمة مرور غير الحالية');
  }

  @override
  Future<SecuritySettings> getSecurity() async {
    await _wait();
    return _security;
  }

  @override
  Future<SecuritySettings> setTwoFactor({required bool enabled}) async {
    await Future<void>.delayed(_latency ~/ 2);
    return _security = _security.copyWith(twoFactor: enabled);
  }

  @override
  Future<SecuritySettings> setBiometric({required bool enabled}) async {
    await Future<void>.delayed(_latency ~/ 2);
    return _security = _security.copyWith(biometric: enabled);
  }

  @override
  Future<SecuritySettings> signOutDevice(String deviceId) async {
    await _wait();
    return _security = _security.copyWith(
      devices: [
        for (final device in _security.devices)
          if (device.id != deviceId || device.isCurrent) device,
      ],
    );
  }

  @override
  Future<MyAccount> updateName(String name) async {
    await _wait();
    if (name.trim().isEmpty) _reject(ApiEndpoints.meName, 'اكتب اسمك');
    return _account = _account.copyWith(name: name.trim());
  }

  @override
  Future<AccountVerification> submitProfileDetails(ProfileUpdate details) async {
    await _wait();
    final verification = _account.verification.copyWith(profile: VerificationState.verified);
    _account = _account.copyWith(
      name: details.name,
      country: details.country,
      city: details.city,
      bio: details.bio,
      avatarUrl: details.avatarPath,
      verification: verification,
    );
    return verification;
  }

  @override
  Future<AccountVerification> submitBusinessProfile(BusinessProfile profile) async {
    await _wait();
    // السجل التجاري بيتراجع من الإدارة، وبدونه البيانات بتنحفظ على طول
    final verification = _account.verification.copyWith(
      profile: profile.skipVerification ? VerificationState.verified : VerificationState.pending,
    );
    _account = _account.copyWith(
      name: profile.fullName,
      country: profile.hqCountry,
      city: profile.hqCity,
      verification: verification,
    );
    return verification;
  }

  @override
  Future<AccountVerification> submitIdentity(IdentitySubmission submission) async {
    await _wait();
    final verification = _account.verification.copyWith(identity: VerificationState.pending);
    _account = _account.copyWith(verification: verification);
    return verification;
  }

  @override
  Future<AccountVerification> submitSelfie(String path) async {
    await _wait();
    final verification = _account.verification.copyWith(selfie: VerificationState.pending);
    _account = _account.copyWith(verification: verification);
    return verification;
  }

  @override
  Future<NotificationSettings> getNotificationSettings() async {
    await _wait();
    return _notifications;
  }

  @override
  Future<NotificationSettings> setNotification(NotificationSetting setting, {required bool enabled}) async {
    await Future<void>.delayed(_latency ~/ 2);
    return _notifications = _notifications.toggled(setting, on: enabled);
  }

  @override
  Future<void> logout() => Future<void>.delayed(_latency ~/ 2);

  @override
  Future<void> deleteAccount({String? reason}) => _wait();
}
