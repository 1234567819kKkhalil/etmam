import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/register_params.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// إنشاء حساب لأي نوع برقم الجوال بس ← رمز تحقق.
/// باقي البيانات بتنطلب بـ «توثيق الحساب»، والاسم لحاله أول ما يضيف إعلان.
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(
    this._repository, {
    required AccountType accountType,
    required Country initialCountry,
    BusinessKind? businessKind,
  }) : super(RegisterState(accountType: accountType, businessKind: businessKind, country: initialCountry));

  final AuthRepository _repository;

  void selectCountry(Country country) {
    if (country == state.country) return;
    emit(state.copyWith(country: country));
  }

  void setTermsAccepted({required bool accepted}) => emit(state.copyWith(acceptedTerms: accepted));

  /// [phone] بدون مفتاح الدولة.
  Future<void> submit({required String phone}) async {
    if (state.isSubmitting || !state.acceptedTerms) return;

    emit(state.copyWith(status: RegisterStatus.submitting));
    final result = await _repository.register(
      RegisterParams(
        accountType: state.accountType,
        businessKind: state.businessKind,
        phone: phone.trim(),
        country: state.country,
      ),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: RegisterStatus.failure, errorMessage: failure.message)),
      (challenge) => emit(state.copyWith(status: RegisterStatus.otpSent, challenge: challenge)),
    );
  }

  /// بعد ما يرجع من رمز التحقق (تغيير الرقم).
  void resetStatus() => emit(state.copyWith(status: RegisterStatus.editing));
}
