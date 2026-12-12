import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/profile/data/datasources/account_remote_data_source.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/business_profile.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';

class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl(this._remote);

  final AccountRemoteDataSource _remote;

  @override
  ResultFuture<MyAccount> getAccount() => safeCall(_remote.getAccount);

  @override
  ResultFuture<MyAccount> updateProfile(ProfileUpdate update) => safeCall(() => _remote.updateProfile(update));

  @override
  ResultFuture<OtpChallenge> requestPhoneChange(String phone) => safeCall(() => _remote.requestPhoneChange(phone));

  @override
  ResultFuture<MyAccount> confirmPhoneChange({required String challengeId, required String code}) =>
      safeCall(() => _remote.confirmPhoneChange(challengeId: challengeId, code: code));

  @override
  ResultFuture<void> changePassword({required String current, required String password}) =>
      safeCall(() => _remote.changePassword(current: current, password: password));

  @override
  ResultFuture<SecuritySettings> getSecurity() => safeCall(_remote.getSecurity);

  @override
  ResultFuture<SecuritySettings> setTwoFactor({required bool enabled}) =>
      safeCall(() => _remote.setTwoFactor(enabled: enabled));

  @override
  ResultFuture<SecuritySettings> setBiometric({required bool enabled}) =>
      safeCall(() => _remote.setBiometric(enabled: enabled));

  @override
  ResultFuture<SecuritySettings> signOutDevice(String deviceId) => safeCall(() => _remote.signOutDevice(deviceId));

  @override
  ResultFuture<MyAccount> updateName(String name) => safeCall(() => _remote.updateName(name));

  @override
  ResultFuture<AccountVerification> submitProfileDetails(ProfileUpdate details) =>
      safeCall(() => _remote.submitProfileDetails(details));

  @override
  ResultFuture<AccountVerification> submitBusinessProfile(BusinessProfile profile) =>
      safeCall(() => _remote.submitBusinessProfile(profile));

  @override
  ResultFuture<AccountVerification> submitIdentity(IdentitySubmission submission) =>
      safeCall(() => _remote.submitIdentity(submission));

  @override
  ResultFuture<AccountVerification> submitSelfie(String path) => safeCall(() => _remote.submitSelfie(path));

  @override
  ResultFuture<NotificationSettings> getNotificationSettings() => safeCall(_remote.getNotificationSettings);

  @override
  ResultFuture<NotificationSettings> setNotification(NotificationSetting setting, {required bool enabled}) =>
      safeCall(() => _remote.setNotification(setting, enabled: enabled));

  @override
  ResultFuture<void> logout() => safeCall(_remote.logout);

  @override
  ResultFuture<void> deleteAccount({String? reason}) => safeCall(() => _remote.deleteAccount(reason: reason));
}
