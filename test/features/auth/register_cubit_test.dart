import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/cubit/register_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/register_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository repository;

  const user = User(id: '1', name: 'خالد العنزي', phone: '+966551234567', countryCode: 'SA');

  setUpAll(() {
    registerFallbackValue(
      const RegisterParams(
        accountType: AccountType.sellerBuyer,
        fullName: '',
        phone: '',
        country: Country.kuwait,
        city: '',
        password: '',
      ),
    );
  });

  setUp(() => repository = _MockAuthRepository());

  RegisterCubit build() =>
      RegisterCubit(repository, accountType: AccountType.sellerBuyer, initialCountry: Country.saudi);

  group('RegisterCubit', () {
    test('starts with the session country and no city', () {
      final cubit = build();
      expect(cubit.state.country, Country.saudi);
      expect(cubit.state.city, isNull);
    });

    blocTest<RegisterCubit, RegisterState>(
      'changing the country clears the selected city',
      build: build,
      seed: () => const RegisterState(accountType: AccountType.sellerBuyer, country: Country.saudi, city: 'الرياض'),
      act: (cubit) => cubit.selectCountry(Country.kuwait),
      expect: () => const [RegisterState(accountType: AccountType.sellerBuyer, country: Country.kuwait)],
    );

    blocTest<RegisterCubit, RegisterState>(
      'does not submit before accepting the terms',
      build: build,
      seed: () => const RegisterState(accountType: AccountType.sellerBuyer, country: Country.saudi, city: 'الرياض'),
      act: (cubit) => cubit.submit(fullName: 'خالد', phone: '551234567', password: '12345678'),
      expect: () => const <RegisterState>[],
      verify: (_) => verifyNever(() => repository.register(any())),
    );

    blocTest<RegisterCubit, RegisterState>(
      'emits submitting then success with the user',
      setUp: () => when(() => repository.register(any())).thenAnswer((_) async => const Right<Failure, User>(user)),
      build: build,
      seed: () => const RegisterState(
        accountType: AccountType.sellerBuyer,
        country: Country.saudi,
        city: 'الرياض',
        acceptedTerms: true,
      ),
      act: (cubit) => cubit.submit(fullName: ' خالد العنزي ', phone: '551234567', password: '12345678'),
      expect: () => [
        isA<RegisterState>().having((s) => s.status, 'status', RegisterStatus.submitting),
        isA<RegisterState>()
            .having((s) => s.status, 'status', RegisterStatus.success)
            .having((s) => s.user, 'user', user),
      ],
      verify: (_) {
        final params = verify(() => repository.register(captureAny())).captured.single as RegisterParams;
        expect(params.fullName, 'خالد العنزي');
        expect(params.fullPhone, '+966551234567');
      },
    );
  });
}
