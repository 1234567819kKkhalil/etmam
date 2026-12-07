import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/business/cubit/otp_cubit.dart';
import 'package:etmam/features/auth/presentation/business/cubit/otp_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository repository;

  const challenge = OtpChallenge(id: 'c1', phoneLastDigits: '4567', resendAfterSeconds: 42);
  const user = User(id: '1', name: 'خالد', phone: '+966551234567', countryCode: 'SA');

  setUp(() => repository = _MockAuthRepository());

  group('OtpState', () {
    test('formats the countdown like Figma (00:42)', () {
      expect(const OtpState(challenge: challenge, secondsLeft: 42).countdown, '00:42');
      expect(const OtpState(challenge: challenge, secondsLeft: 65).countdown, '01:05');
    });

    test('is complete only with 4 digits', () {
      expect(const OtpState(challenge: challenge, secondsLeft: 0, code: '472').isComplete, isFalse);
      expect(const OtpState(challenge: challenge, secondsLeft: 0, code: '4721').isComplete, isTrue);
    });
  });

  group('OtpCubit', () {
    blocTest<OtpCubit, OtpState>(
      'verifies a complete code',
      setUp: () => when(
        () => repository.verifyOtp(challengeId: 'c1', code: '4721'),
      ).thenAnswer((_) async => const Right<Failure, User>(user)),
      build: () => OtpCubit(repository, challenge: challenge),
      act: (cubit) async {
        cubit.codeChanged('4721');
        await cubit.verify();
      },
      skip: 1,
      expect: () => [
        isA<OtpState>().having((s) => s.status, 'status', OtpStatus.verifying),
        isA<OtpState>().having((s) => s.status, 'status', OtpStatus.verified).having((s) => s.user, 'user', user),
      ],
    );

    blocTest<OtpCubit, OtpState>(
      'clears the code when it is wrong',
      setUp: () => when(
        () => repository.verifyOtp(challengeId: 'c1', code: '0000'),
      ).thenAnswer((_) async => const Left<Failure, User>(ServerFailure('الرمز غير صحيح'))),
      build: () => OtpCubit(repository, challenge: challenge),
      act: (cubit) async {
        cubit.codeChanged('0000');
        await cubit.verify();
      },
      skip: 2,
      expect: () => [
        isA<OtpState>()
            .having((s) => s.status, 'status', OtpStatus.failure)
            .having((s) => s.code, 'code', isEmpty)
            .having((s) => s.errorMessage, 'message', 'الرمز غير صحيح'),
      ],
    );

    test('cannot resend while the countdown is running', () async {
      final cubit = OtpCubit(repository, challenge: challenge);
      await cubit.resend();
      verifyNever(() => repository.resendOtp(any()));
      await cubit.close();
    });
  });
}
