import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:etmam/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository repository;

  const challenge = OtpChallenge(id: 'r1', phoneLastDigits: '4567', resendAfterSeconds: 42);
  const codeStep = ForgotPasswordState(
    country: Country.saudi,
    step: ForgotPasswordStep.code,
    challenge: challenge,
    secondsLeft: 42,
  );

  setUp(() => repository = _MockAuthRepository());

  ForgotPasswordCubit build() => ForgotPasswordCubit(repository, initialCountry: Country.saudi);

  group('ForgotPasswordCubit', () {
    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'sends the code with the dial code and moves to the code step',
      setUp: () => when(
        () => repository.requestPasswordReset(phone: '+966551234567'),
      ).thenAnswer((_) async => const Right<Failure, OtpChallenge>(challenge)),
      build: build,
      act: (cubit) => cubit.sendCode('551234567'),
      expect: () => [
        isA<ForgotPasswordState>().having((s) => s.isLoading, 'loading', isTrue),
        isA<ForgotPasswordState>()
            .having((s) => s.step, 'step', ForgotPasswordStep.code)
            .having((s) => s.challenge, 'challenge', challenge)
            .having((s) => s.countdown, 'countdown', '00:42'),
      ],
    );

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'stays on the phone step when the number is unknown',
      setUp: () => when(
        () => repository.requestPasswordReset(phone: any(named: 'phone')),
      ).thenAnswer((_) async => const Left<Failure, OtpChallenge>(ServerFailure('الرقم غير مسجّل'))),
      build: build,
      act: (cubit) => cubit.sendCode('551234567'),
      skip: 1,
      expect: () => [
        isA<ForgotPasswordState>()
            .having((s) => s.step, 'step', ForgotPasswordStep.phone)
            .having((s) => s.status, 'status', ForgotPasswordStatus.failure)
            .having((s) => s.errorMessage, 'message', 'الرقم غير مسجّل'),
      ],
    );

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'a correct code keeps the reset token and opens the new password step',
      setUp: () => when(
        () => repository.verifyPasswordResetCode(challengeId: 'r1', code: '4721'),
      ).thenAnswer((_) async => const Right<Failure, String>('token-1')),
      build: build,
      seed: () => codeStep.copyWith(code: '4721'),
      act: (cubit) => cubit.verifyCode(),
      skip: 1,
      expect: () => [
        isA<ForgotPasswordState>()
            .having((s) => s.step, 'step', ForgotPasswordStep.newPassword)
            .having((s) => s.resetToken, 'token', 'token-1'),
      ],
    );

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'a wrong code clears the boxes and shows the error',
      setUp: () => when(
        () => repository.verifyPasswordResetCode(challengeId: 'r1', code: '0000'),
      ).thenAnswer((_) async => const Left<Failure, String>(ServerFailure('الرمز غير صحيح'))),
      build: build,
      seed: () => codeStep.copyWith(code: '0000'),
      act: (cubit) => cubit.verifyCode(),
      skip: 1,
      expect: () => [
        isA<ForgotPasswordState>()
            .having((s) => s.hasCodeError, 'code error', isTrue)
            .having((s) => s.code, 'code', isEmpty),
      ],
    );

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'saves the new password with the reset token',
      setUp: () => when(
        () => repository.resetPassword(resetToken: 'token-1', newPassword: 'Etmam2026'),
      ).thenAnswer((_) async => const Right<Failure, Unit>(unit)),
      build: build,
      seed: () => codeStep.copyWith(step: ForgotPasswordStep.newPassword, resetToken: 'token-1'),
      act: (cubit) => cubit.savePassword('Etmam2026'),
      skip: 1,
      expect: () => [
        isA<ForgotPasswordState>().having((s) => s.status, 'status', ForgotPasswordStatus.completed),
      ],
    );

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'back from the code step returns to the phone step',
      build: build,
      seed: () => codeStep.copyWith(code: '47'),
      act: (cubit) => expect(cubit.back(), isTrue),
      expect: () => [
        isA<ForgotPasswordState>()
            .having((s) => s.step, 'step', ForgotPasswordStep.phone)
            .having((s) => s.code, 'code', isEmpty),
      ],
    );

    test('back on the phone step lets the page close', () async {
      final cubit = build();
      expect(cubit.back(), isFalse);
      await cubit.close();
    });

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'cannot resend while the countdown is running',
      build: build,
      seed: () => codeStep,
      act: (cubit) => cubit.resend(),
      expect: () => const <ForgotPasswordState>[],
      verify: (_) => verifyNever(() => repository.resendOtp(any())),
    );
  });
}
