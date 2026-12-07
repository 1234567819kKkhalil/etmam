import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/business_register_params.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/business/business_flow_config.dart';
import 'package:etmam/features/auth/presentation/business/cubit/business_register_cubit.dart';
import 'package:etmam/features/auth/presentation/business/cubit/business_register_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository repository;

  const challenge = OtpChallenge(id: 'c1', phoneLastDigits: '4567');
  const values = (
    fullName: 'خالد عبد الرحمن العنزي',
    phone: '551234567',
    password: '12345678',
    companyName: 'شركة الساحل للتوزيع',
    brandName: '',
    establishedYear: '2015',
    fleetSize: '18',
    pointsOfSale: '220',
    crNumber: '1010 456 789',
  );

  setUpAll(() {
    registerFallbackValue(
      const BusinessRegisterParams(
        kind: BusinessKind.agency,
        fullName: '',
        roleId: '',
        phone: '',
        phoneCountry: Country.kuwait,
        password: '',
        companyName: '',
        hqCountry: Country.kuwait,
        hqCity: '',
        sectorIds: [],
        skipVerification: false,
      ),
    );
  });

  setUp(() => repository = _MockAuthRepository());

  BusinessRegisterCubit build(BusinessKind kind) =>
      BusinessRegisterCubit(repository, config: BusinessFlowConfig(kind), initialCountry: Country.saudi);

  group('BusinessFlowConfig', () {
    test('distributor has 4 steps, the others 3', () {
      expect(const BusinessFlowConfig(BusinessKind.distributor).steps, hasLength(4));
      for (final kind in [BusinessKind.agency, BusinessKind.products, BusinessKind.factory]) {
        expect(BusinessFlowConfig(kind).steps, hasLength(3));
      }
    });

    test('only the agency must verify', () {
      expect(const BusinessFlowConfig(BusinessKind.agency).verificationRequired, isTrue);
      expect(const BusinessFlowConfig(BusinessKind.factory).verificationRequired, isFalse);
    });

    test('factory uses industries with «all» first, distributor picks many sectors', () {
      expect(const BusinessFlowConfig(BusinessKind.factory).sectorOptions.first.id, 'all');
      expect(const BusinessFlowConfig(BusinessKind.distributor).multiSector, isTrue);
    });
  });

  group('BusinessRegisterCubit', () {
    test('moves forward and back between steps', () {
      final cubit = build(BusinessKind.agency)..nextStep();
      expect(cubit.state.stepIndex, 1);
      expect(cubit.previousStep(), isTrue);
      expect(cubit.state.stepIndex, 0);
      expect(cubit.previousStep(), isFalse);
    });

    blocTest<BusinessRegisterCubit, BusinessRegisterState>(
      'changing the HQ country clears the city and coverage',
      build: () => build(BusinessKind.distributor),
      seed: () => const BusinessRegisterState(
        phoneCountry: Country.saudi,
        hqCountry: Country.saudi,
        hqCity: 'الرياض',
        coverageIds: {'riyadh'},
      ),
      act: (cubit) => cubit.setHqCountry(Country.kuwait),
      expect: () => const [BusinessRegisterState(phoneCountry: Country.saudi, hqCountry: Country.kuwait)],
    );

    blocTest<BusinessRegisterCubit, BusinessRegisterState>(
      'toggling a channel twice removes it',
      build: () => build(BusinessKind.distributor),
      act: (cubit) => cubit
        ..toggleChannel('horeca')
        ..toggleChannel('horeca'),
      expect: () => [
        isA<BusinessRegisterState>().having((s) => s.channelIds, 'channels', {'horeca'}),
        isA<BusinessRegisterState>().having((s) => s.channelIds, 'channels', isEmpty),
      ],
    );

    blocTest<BusinessRegisterCubit, BusinessRegisterState>(
      'skip verification sends no CR data and opens OTP',
      setUp: () => when(
        () => repository.registerBusiness(any()),
      ).thenAnswer((_) async => const Right<Failure, OtpChallenge>(challenge)),
      build: () => build(BusinessKind.distributor),
      seed: () => const BusinessRegisterState(
        phoneCountry: Country.saudi,
        hqCountry: Country.saudi,
        stepIndex: 3,
        roleId: 'owner',
        hqCity: 'الرياض',
        sectorIds: ['food_beverages'],
        acceptedTerms: true,
      ),
      act: (cubit) => cubit.submit(values, skipVerification: true),
      expect: () => [
        isA<BusinessRegisterState>().having((s) => s.status, 'status', BusinessRegisterStatus.submitting),
        isA<BusinessRegisterState>()
            .having((s) => s.status, 'status', BusinessRegisterStatus.otpSent)
            .having((s) => s.challenge, 'challenge', challenge),
      ],
      verify: (_) {
        final params = verify(() => repository.registerBusiness(captureAny())).captured.single as BusinessRegisterParams;
        expect(params.skipVerification, isTrue);
        expect(params.crNumber, isNull);
        expect(params.establishedYear, 2015);
        expect(params.fleetSize, 18);
      },
    );

    blocTest<BusinessRegisterCubit, BusinessRegisterState>(
      'agency cannot skip verification even if asked',
      setUp: () => when(
        () => repository.registerBusiness(any()),
      ).thenAnswer((_) async => const Right<Failure, OtpChallenge>(challenge)),
      build: () => build(BusinessKind.agency),
      seed: () => const BusinessRegisterState(
        phoneCountry: Country.saudi,
        hqCountry: Country.saudi,
        stepIndex: 2,
        roleId: 'owner',
        hqCity: 'الرياض',
        sectorIds: ['food_beverages'],
        acceptedTerms: true,
      ),
      act: (cubit) => cubit.submit(values, skipVerification: true),
      verify: (_) {
        final params = verify(() => repository.registerBusiness(captureAny())).captured.single as BusinessRegisterParams;
        expect(params.skipVerification, isFalse);
        expect(params.crNumber, '1010456789');
      },
    );
  });
}
