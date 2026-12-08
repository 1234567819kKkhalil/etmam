import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';

/// الإعدادات · حسابي (ST01–ST06، ST13، ST14).
abstract interface class AccountRepository {
  ResultFuture<MyAccount> getAccount();

  /// ST02.
  ResultFuture<MyAccount> updateProfile(ProfileUpdate update);

  /// ST03 / ST17: بيبعت رمز على الرقم الجديد.
  ResultFuture<OtpChallenge> requestPhoneChange(String phone);

  /// بعد ما يدخّل الرمز.
  ResultFuture<MyAccount> confirmPhoneChange({required String challengeId, required String code});

  /// ST04 / ST16.
  ResultFuture<void> changePassword({required String current, required String password});

  ResultFuture<SecuritySettings> getSecurity();

  ResultFuture<SecuritySettings> setTwoFactor({required bool enabled});

  ResultFuture<SecuritySettings> setBiometric({required bool enabled});

  /// «تسجيل خروج» جهاز تاني.
  ResultFuture<SecuritySettings> signOutDevice(String deviceId);

  /// ST05-1.
  ResultFuture<AccountVerification> submitIdentity(IdentitySubmission submission);

  /// ST05-2 ← ST05-3.
  ResultFuture<AccountVerification> submitSelfie(String path);

  /// ST06.
  ResultFuture<NotificationSettings> getNotificationSettings();

  ResultFuture<NotificationSettings> setNotification(NotificationSetting setting, {required bool enabled});

  /// ST13: بيلغي التوكن عند السيرفر (والجلسة بتتسكّر محلياً بكل الأحوال).
  ResultFuture<void> logout();

  /// ST14. [reason]: اختياري.
  ResultFuture<void> deleteAccount({String? reason});
}
