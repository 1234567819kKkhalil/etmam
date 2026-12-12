import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/entities/business_profile.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_flow_config.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAccountRepository extends Mock implements AccountRepository;

void main() {
  late _MockAccountRepository repository;

  const verification = AccountVerification(profile: VerificationState.pending);
  const values = (
    fullName: 'خالد عبد الرحمن العنزي',
    companyName: 'شركة الساحل للتوزيع',
    brandName: '',
    establishedYear: '2015',
    fleetSize: '18',
    pointsOfSale: '220',
    crNumber: '1010 456 789',
  );

  setUpAll(() {
    registerFallbackValue(
      const BusinessProfile(
        kind: BusinessKind.agency,
        fullName: '',
        roleId: '',
        companyName: '',
        hqCountry: Country.kuwait,
        hqCity: '',
        sectorIds: [],
        skipVerification: false,
      ),
    );
  });

  setUp(() => repository = _MockAccountRepository());

  BusinessProfileCubit build(BusinessKind kind) =>
      BusinessProfileCubit(repository, config: BusinessFlowConfig(kind), initialCountry: Country.saudi);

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

  group('BusinessProfileCubit', () {
    test('moves forward and back between steps', () {
      final cubit = build(BusinessKind.agency)..nextStep();
      expect(cubit.state.stepIndex, 1);
      expect(cubit.previousStep(), isTrue);
      expect(cubit.state.stepIndex, 0);
      expect(cubit.previousStep(), isFalse);
    });

    blocTest<BusinessProfileCubit, BusinessProfileState>(
      'changing the HQ country clears the city and coverage',
      build: () => build(BusinessKind.distributor),
      seed: () => const BusinessProfileState(
        hqCountry: Country.saudi,
        hqCity: 'الرياض',
        coverageIds: {'riyadh'},
      ),
      act: (cubit) => cubit.setHqCountry(Country.kuwait),
      expect: () => const [BusinessProfileState(hqCountry: Country.kuwait)],
    );

    blocTest<BusinessProfileCubit, BusinessProfileState>(
      'toggling a channel twice removes it',
      build: () => build(BusinessKind.distributor),
      act: (cubit) => cubit
        ..toggleChannel('horeca')
        ..toggleChannel('horeca'),
      expect: () => [
        isA<BusinessProfileState>().having((s) => s.channelIds, 'channels', {'horeca'}),
        isA<BusinessProfileState>().having((s) => s.channelIds, 'channels', isEmpty),
      ],
    );

    blocTest<BusinessProfileCubit, BusinessProfileState>(
      'skip verification sends no CR data and finishes with the new verification state',
      setUp: () => when(
        () => repository.submitBusinessProfile(any()),
      ).thenAnswer((_) async => const Right<Failure, AccountVerification>(verification)),
      build: () => build(BusinessKind.distributor),
      seed: () => const BusinessProfileState(
        hqCountry: Country.saudi,
        stepIndex: 3,
        roleId: 'owner',
        hqCity: 'الرياض',
        sectorIds: ['food_beverages'],
      ),
      act: (cubit) => cubit.submit(values, skipVerification: true),
      expect: () => [
        isA<BusinessProfileState>().having((s) => s.status, 'status', BusinessProfileStatus.submitting),
        isA<BusinessProfileState>()
            .having((s) => s.status, 'status', BusinessProfileStatus.submitted)
            .having((s) => s.verification, 'verification', verification),
      ],
      verify: (_) {
        final params = verify(() => repository.submitBusinessProfile(captureAny())).captured.single as BusinessProfile;
        expect(params.skipVerification, isTrue);
        expect(params.crNumber, isNull);
        expect(params.establishedYear, 2015);
        expect(params.fleetSize, 18);
      },
    );

    blocTest<BusinessProfileCubit, BusinessProfileState>(
      'agency cannot skip verification even if asked',
      setUp: () => when(
        () => repository.submitBusinessProfile(any()),
      ).thenAnswer((_) async => const Right<Failure, AccountVerification>(verification)),
      build: () => build(BusinessKind.agency),
      seed: () => const BusinessProfileState(
        hqCountry: Country.saudi,
        stepIndex: 2,
        roleId: 'owner',
        hqCity: 'الرياض',
        sectorIds: ['food_beverages'],
      ),
      act: (cubit) => cubit.submit(values, skipVerification: true),
      verify: (_) {
        final params = verify(() => repository.submitBusinessProfile(captureAny())).captured.single as BusinessProfile;
        expect(params.skipVerification, isFalse);
        expect(params.crNumber, '1010456789');
      },
    );
  });
}
