import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:etmam/features/auth/domain/entities/business_register_params.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote, this._session);

  final AuthRemoteDataSource _remote;
  final SessionManager _session;

  @override
  ResultFuture<User> login({required String phone, required String password}) {
    return safeCall<User>(() async {
      final result = await _remote.login(phone: phone, password: password);
      await _session.onLoggedIn(result.token);
      await _session.setBusinessAccount(kind: result.user.businessKind?.apiValue, name: result.user.businessName);
      return result.user;
    });
  }

  @override
  ResultFuture<User> register(RegisterParams params) {
    return safeCall<User>(() async {
      final result = await _remote.register(params);
      await _session.onLoggedIn(result.token);
      await _session.setBusinessAccount(kind: result.user.businessKind?.apiValue, name: result.user.businessName);
      return result.user;
    });
  }

  @override
  ResultFuture<OtpChallenge> registerBusiness(BusinessRegisterParams params) {
    return safeCall<OtpChallenge>(() => _remote.registerBusiness(params));
  }

  @override
  ResultFuture<User> verifyOtp({required String challengeId, required String code}) {
    return safeCall<User>(() async {
      final result = await _remote.verifyOtp(challengeId: challengeId, code: code);
      await _session.onLoggedIn(result.token);
      await _session.setBusinessAccount(kind: result.user.businessKind?.apiValue, name: result.user.businessName);
      return result.user;
    });
  }

  @override
  ResultFuture<OtpChallenge> resendOtp(String challengeId) {
    return safeCall<OtpChallenge>(() => _remote.resendOtp(challengeId));
  }

  @override
  ResultFuture<OtpChallenge> requestPasswordReset({required String phone}) {
    return safeCall<OtpChallenge>(() => _remote.requestPasswordReset(phone: phone));
  }

  @override
  ResultFuture<String> verifyPasswordResetCode({required String challengeId, required String code}) {
    return safeCall<String>(() => _remote.verifyPasswordResetCode(challengeId: challengeId, code: code));
  }

  @override
  ResultFuture<Unit> resetPassword({required String resetToken, required String newPassword}) {
    return safeCall<Unit>(() async {
      await _remote.resetPassword(resetToken: resetToken, newPassword: newPassword);
      return unit;
    });
  }

  @override
  Future<void> logout() => _session.logout();
}
