import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/cubit/login_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/login_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository repository;

  const challenge = OtpChallenge(id: 'otp-1', phoneLastDigits: '3456');

  setUp(() => repository = _MockAuthRepository());

  void stubRequest(Either<Failure, OtpChallenge> result) {
    when(() => repository.requestLoginOtp(phone: any(named: 'phone'))).thenAnswer((_) async => result);
  }

  group('LoginCubit', () {
    blocTest<LoginCubit, LoginState>(
      'emits loading then otpSent with the challenge (no password)',
      setUp: () => stubRequest(const Right<Failure, OtpChallenge>(challenge)),
      build: () => LoginCubit(repository),
      act: (cubit) => cubit.requestOtp(phone: '+96555123456'),
      expect: () => const [
        LoginState(status: LoginStatus.loading),
        LoginState(status: LoginStatus.otpSent, challenge: challenge),
      ],
      verify: (_) => verify(() => repository.requestLoginOtp(phone: '+96555123456')).called(1),
    );

    blocTest<LoginCubit, LoginState>(
      'emits loading then failure with message when there is no internet',
      setUp: () => stubRequest(const Left<Failure, OtpChallenge>(NetworkFailure())),
      build: () => LoginCubit(repository),
      act: (cubit) => cubit.requestOtp(phone: '+96555123456'),
      expect: () => const [
        LoginState(status: LoginStatus.loading),
        LoginState(status: LoginStatus.failure, errorMessage: 'تأكد من اتصالك بالإنترنت'),
      ],
    );

    blocTest<LoginCubit, LoginState>(
      'resetStatus goes back to initial and keeps the challenge',
      build: () => LoginCubit(repository),
      seed: () => const LoginState(status: LoginStatus.otpSent, challenge: challenge),
      act: (cubit) => cubit.resetStatus(),
      expect: () => const [LoginState(challenge: challenge)],
    );
  });
}
