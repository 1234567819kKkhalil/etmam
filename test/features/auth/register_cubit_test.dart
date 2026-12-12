import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/cubit/register_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/register_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository repository;

  const challenge = OtpChallenge(id: 'otp-1', phoneLastDigits: '4567');

  setUpAll(() {
    registerFallbackValue(
      const RegisterParams(accountType: AccountType.sellerBuyer, phone: '', country: Country.kuwait),
    );
  });

  setUp(() => repository = _MockAuthRepository());

  RegisterCubit build() =>
      RegisterCubit(repository, accountType: AccountType.sellerBuyer, initialCountry: Country.saudi);

  group('RegisterCubit', () {
    test('starts with the session country and nothing but the phone to fill', () {
      final cubit = build();
      expect(cubit.state.country, Country.saudi);
      expect(cubit.state.businessKind, isNull);
      expect(cubit.state.acceptedTerms, isFalse);
    });

    blocTest<RegisterCubit, RegisterState>(
      'selecting a country updates the dial code',
      build: build,
      act: (cubit) => cubit.selectCountry(Country.kuwait),
      expect: () => const [RegisterState(accountType: AccountType.sellerBuyer, country: Country.kuwait)],
    );

    blocTest<RegisterCubit, RegisterState>(
      'does not submit before accepting the terms',
      build: build,
      act: (cubit) => cubit.submit(phone: '551234567'),
      expect: () => const <RegisterState>[],
      verify: (_) => verifyNever(() => repository.register(any())),
    );

    blocTest<RegisterCubit, RegisterState>(
      'sends only the phone and moves to the OTP step',
      setUp: () => when(
        () => repository.register(any()),
      ).thenAnswer((_) async => const Right<Failure, OtpChallenge>(challenge)),
      build: build,
      seed: () => const RegisterState(accountType: AccountType.sellerBuyer, country: Country.saudi, acceptedTerms: true),
      act: (cubit) => cubit.submit(phone: ' 551234567 '),
      expect: () => [
        isA<RegisterState>().having((s) => s.status, 'status', RegisterStatus.submitting),
        isA<RegisterState>()
            .having((s) => s.status, 'status', RegisterStatus.otpSent)
            .having((s) => s.challenge, 'challenge', challenge),
      ],
      verify: (_) {
        final params = verify(() => repository.register(captureAny())).captured.single as RegisterParams;
        expect(params.fullPhone, '+966551234567');
        expect(params.accountType, AccountType.sellerBuyer);
        expect(params.businessKind, isNull);
      },
    );

    blocTest<RegisterCubit, RegisterState>(
      'business sign-up carries the business kind with the phone only',
      setUp: () => when(
        () => repository.register(any()),
      ).thenAnswer((_) async => const Right<Failure, OtpChallenge>(challenge)),
      build: () => RegisterCubit(
        repository,
        accountType: AccountType.business,
        businessKind: BusinessKind.agency,
        initialCountry: Country.kuwait,
      )..setTermsAccepted(accepted: true),
      act: (cubit) => cubit.submit(phone: '55123456'),
      skip: 1,
      expect: () => [
        isA<RegisterState>().having((s) => s.status, 'status', RegisterStatus.otpSent),
      ],
      verify: (_) {
        final params = verify(() => repository.register(captureAny())).captured.single as RegisterParams;
        expect(params.businessKind, BusinessKind.agency);
        expect(params.fullPhone, '+96555123456');
      },
    );

    blocTest<RegisterCubit, RegisterState>(
      'emits failure with the message when the number is taken',
      setUp: () => when(
        () => repository.register(any()),
      ).thenAnswer((_) async => const Left<Failure, OtpChallenge>(ServerFailure('الرقم مسجّل'))),
      build: build,
      seed: () => const RegisterState(accountType: AccountType.sellerBuyer, country: Country.saudi, acceptedTerms: true),
      act: (cubit) => cubit.submit(phone: '551234567'),
      skip: 1,
      expect: () => [
        isA<RegisterState>()
            .having((s) => s.status, 'status', RegisterStatus.failure)
            .having((s) => s.errorMessage, 'message', 'الرقم مسجّل'),
      ],
    );
  });
}
