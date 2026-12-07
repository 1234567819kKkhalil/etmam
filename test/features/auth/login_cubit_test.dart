import 'package:bloc_test/bloc_test.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/cubit/login_cubit.dart';
import 'package:etmam/features/auth/presentation/cubit/login_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository repository;

  const user = User(id: '1', name: 'خليل', phone: '55123456', countryCode: 'KW');

  setUp(() => repository = _MockAuthRepository());

  void stubLogin(Either<Failure, User> result) {
    when(
      () => repository.login(phone: any(named: 'phone'), password: any(named: 'password')),
    ).thenAnswer((_) async => result);
  }

  group('LoginCubit', () {
    blocTest<LoginCubit, LoginState>(
      'emits loading then success when login works',
      setUp: () => stubLogin(const Right<Failure, User>(user)),
      build: () => LoginCubit(repository),
      act: (cubit) => cubit.login(phone: '55123456', password: '123456'),
      expect: () => const [
        LoginState(status: LoginStatus.loading),
        LoginState(status: LoginStatus.success),
      ],
    );

    blocTest<LoginCubit, LoginState>(
      'emits loading then failure with message when there is no internet',
      setUp: () => stubLogin(const Left<Failure, User>(NetworkFailure())),
      build: () => LoginCubit(repository),
      act: (cubit) => cubit.login(phone: '55123456', password: '123456'),
      expect: () => const [
        LoginState(status: LoginStatus.loading),
        LoginState(status: LoginStatus.failure, errorMessage: 'تأكد من اتصالك بالإنترنت'),
      ],
    );
  });
}
