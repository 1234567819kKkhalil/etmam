import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// إنشاء حساب بائع / مشتري (وتمويل مالي). النصوص بالـ controllers بالصفحة،
/// والاختيارات (الدولة، المدينة، الصورة، الشروط) هون.
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._repository, {required AccountType accountType, required Country initialCountry})
    : super(RegisterState(accountType: accountType, country: initialCountry));

  final AuthRepository _repository;

  /// تغيير الدولة بيفضّي المدينة (لأن المدن بتختلف).
  void selectCountry(Country country) {
    if (country == state.country) return;
    emit(state.copyWith(country: country, city: () => null));
  }

  void selectCity(String? city) => emit(state.copyWith(city: () => city));

  void setAvatar(String? path) => emit(state.copyWith(avatarPath: () => path));

  void setTermsAccepted({required bool accepted}) => emit(state.copyWith(acceptedTerms: accepted));

  Future<void> submit({
    required String fullName,
    required String phone,
    required String password,
    String? bio,
  }) async {
    final city = state.city;
    if (state.isSubmitting || city == null || !state.acceptedTerms) return;

    emit(state.copyWith(status: RegisterStatus.submitting));
    final result = await _repository.register(
      RegisterParams(
        accountType: state.accountType,
        fullName: fullName.trim(),
        phone: phone,
        country: state.country,
        city: city,
        password: password,
        bio: bio?.trim(),
        avatarPath: state.avatarPath,
      ),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: RegisterStatus.failure, errorMessage: failure.message)),
      (user) => emit(state.copyWith(status: RegisterStatus.success, user: user)),
    );
  }
}
