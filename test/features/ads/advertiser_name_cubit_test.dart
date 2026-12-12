import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/ads/presentation/cubit/advertiser_name_cubit.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAccountRepository extends Mock implements AccountRepository;

/// الحساب الجديد بينعمل برقم الجوال بس، فأول إعلان بيطلب الاسم لحاله.
void main() {
  late _MockAccountRepository repository;

  const newAccount = MyAccount(id: '1', name: '', phone: '+96555123456', country: Country.kuwait);

  setUp(() => repository = _MockAccountRepository());

  blocTest<AdvertiserNameCubit, AdvertiserNameState>(
    'an account without a name must enter it before posting',
    setUp: () => when(repository.getAccount).thenAnswer((_) async => const Right<Failure, MyAccount>(newAccount)),
    build: () => AdvertiserNameCubit(repository),
    act: (cubit) => cubit.check(),
    expect: () => const [AdvertiserNameState(status: AdvertiserNameStatus.missing)],
  );

  blocTest<AdvertiserNameCubit, AdvertiserNameState>(
    'saving the name lets the user continue',
    setUp: () => when(
      () => repository.updateName(any()),
    ).thenAnswer((_) async => const Right<Failure, MyAccount>(newAccount)),
    build: () => AdvertiserNameCubit(repository),
    seed: () => const AdvertiserNameState(status: AdvertiserNameStatus.missing),
    act: (cubit) => cubit.save(' فهد العتيبي '),
    expect: () => const [
      AdvertiserNameState(status: AdvertiserNameStatus.saving),
      AdvertiserNameState(status: AdvertiserNameStatus.ready),
    ],
    verify: (_) => verify(() => repository.updateName('فهد العتيبي')).called(1),
  );

  blocTest<AdvertiserNameCubit, AdvertiserNameState>(
    'a failed save keeps asking with the error',
    setUp: () => when(
      () => repository.updateName(any()),
    ).thenAnswer((_) async => const Left<Failure, MyAccount>(NetworkFailure())),
    build: () => AdvertiserNameCubit(repository),
    seed: () => const AdvertiserNameState(status: AdvertiserNameStatus.missing),
    act: (cubit) => cubit.save('فهد'),
    skip: 1,
    expect: () => const [
      AdvertiserNameState(status: AdvertiserNameStatus.missing, errorMessage: 'تأكد من اتصالك بالإنترنت'),
    ],
  );
}
