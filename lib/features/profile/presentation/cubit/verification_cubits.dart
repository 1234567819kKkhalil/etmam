import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class CompleteProfileState extends Equatable {
  const CompleteProfileState({
    required this.country,
    this.city,
    this.avatarPath,
    this.submitting = false,
    this.errorMessage,
  });

  final Country country;
  final String? city;
  final String? avatarPath;
  final bool submitting;
  final String? errorMessage;

  /// لتغيير حقل لـ null استعمل دالة: copyWith(city: () => null).
  CompleteProfileState copyWith({
    Country? country,
    ValueGetter<String?>? city,
    ValueGetter<String?>? avatarPath,
    bool? submitting,
    String? errorMessage,
  }) {
    return CompleteProfileState(
      country: country ?? this.country,
      city: city != null ? city() : this.city,
      avatarPath: avatarPath != null ? avatarPath() : this.avatarPath,
      submitting: submitting ?? this.submitting,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [country, city, avatarPath, submitting, errorMessage];
}

/// ST05-0 · بيانات الحساب للفرد (بائع / مشتري، تمويل): الحقول اللي كانت بإنشاء الحساب
/// (الصورة، الاسم، الدولة، المدينة، النبذة). الحساب انعمل برقم الجوال بس، وهون بيكمّلها.
class CompleteProfileCubit extends Cubit<CompleteProfileState> {
  CompleteProfileCubit(this._repository, this._picker, {required Country initialCountry})
    : super(CompleteProfileState(country: initialCountry));

  final AccountRepository _repository;
  final MediaPicker _picker;

  /// تغيير الدولة بيفضّي المدينة (لأن المدن بتختلف).
  void selectCountry(Country country) {
    if (country == state.country) return;
    emit(state.copyWith(country: country, city: () => null));
  }

  void selectCity(String? city) => emit(state.copyWith(city: () => city));

  Future<void> pickAvatar() async {
    final file = await _picker.pickImage();
    if (file == null || isClosed) return;
    emit(state.copyWith(avatarPath: () => file.path));
  }

  /// حالة التوثيق بعد الإرسال، أو null إذا فشل (والرسالة بـ errorMessage).
  Future<AccountVerification?> submit({required String fullName, String bio = ''}) async {
    final city = state.city;
    if (state.submitting || city == null) return null;
    emit(state.copyWith(submitting: true));
    final result = await _repository.submitProfileDetails(
      ProfileUpdate(
        name: fullName.trim(),
        country: state.country,
        city: city,
        bio: bio.trim(),
        avatarPath: state.avatarPath,
      ),
    );
    if (isClosed) return result.toNullable();
    return result.fold<AccountVerification?>(
      (failure) {
        emit(state.copyWith(submitting: false, errorMessage: failure.message));
        return null;
      },
      (verification) {
        emit(state.copyWith(submitting: false));
        return verification;
      },
    );
  }
}

final class IdentityUploadState extends Equatable {
  const IdentityUploadState({
    this.type = IdentityType.nationalId,
    this.frontPath,
    this.backPath,
    this.submitting = false,
    this.errorMessage,
  });

  final IdentityType type;
  final String? frontPath;
  final String? backPath;
  final bool submitting;
  final String? errorMessage;

  bool get bothSides => frontPath != null && backPath != null;

  IdentityUploadState copyWith({
    IdentityType? type,
    String? Function()? frontPath,
    String? Function()? backPath,
    bool? submitting,
    String? errorMessage,
  }) {
    return IdentityUploadState(
      type: type ?? this.type,
      frontPath: frontPath == null ? this.frontPath : frontPath(),
      backPath: backPath == null ? this.backPath : backPath(),
      submitting: submitting ?? this.submitting,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [type, frontPath, backPath, submitting, errorMessage];
}

/// ST05-1 · الهوية الوطنية / الإقامة: النوع والرقم والوجهين.
class IdentityUploadCubit extends Cubit<IdentityUploadState> {
  IdentityUploadCubit(this._repository, this._picker) : super(const IdentityUploadState());

  final AccountRepository _repository;
  final MediaPicker _picker;

  void setType(IdentityType type) => emit(state.copyWith(type: type));

  /// [front]: الوجه الأمامي، وإلا الخلفي.
  Future<void> pick({required bool front, required bool fromCamera}) async {
    final file = await _picker.pickImage(fromCamera: fromCamera);
    if (file == null || isClosed) return;
    emit(front ? state.copyWith(frontPath: () => file.path) : state.copyWith(backPath: () => file.path));
  }

  void remove({required bool front}) =>
      emit(front ? state.copyWith(frontPath: () => null) : state.copyWith(backPath: () => null));

  Future<bool> submit(String number) async {
    final front = state.frontPath;
    final back = state.backPath;
    if (front == null || back == null) return false;
    emit(state.copyWith(submitting: true));
    final result = await _repository.submitIdentity(
      IdentitySubmission(type: state.type, number: number.trim(), frontPath: front, backPath: back),
    );
    if (isClosed) return result.isRight();
    final error = result.fold((failure) => failure.message, (_) => null);
    emit(state.copyWith(submitting: false, errorMessage: error));
    return error == null;
  }
}

final class SelfieState extends Equatable {
  const SelfieState({this.path, this.submitting = false, this.verification, this.errorMessage});

  /// الصورة اللي انلقطت (بتطلع جوا الإطار).
  final String? path;
  final bool submitting;

  /// بعد الإرسال (ST05-3).
  final AccountVerification? verification;
  final String? errorMessage;

  SelfieState copyWith({
    String? Function()? path,
    bool? submitting,
    AccountVerification? verification,
    String? errorMessage,
  }) {
    return SelfieState(
      path: path == null ? this.path : path(),
      submitting: submitting ?? this.submitting,
      verification: verification ?? this.verification,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [path, submitting, verification, errorMessage];
}

/// ST05-2 · السيلفي.
class SelfieCubit extends Cubit<SelfieState> {
  SelfieCubit(this._repository, this._picker) : super(const SelfieState());

  final AccountRepository _repository;
  final MediaPicker _picker;

  Future<void> capture({bool fromCamera = true}) async {
    final file = await _picker.pickImage(fromCamera: fromCamera);
    if (file == null || isClosed) return;
    emit(state.copyWith(path: () => file.path));
  }

  void retake() => emit(state.copyWith(path: () => null));

  /// حالة التوثيق بعد الإرسال، أو null إذا فشل.
  Future<AccountVerification?> submit() async {
    final path = state.path;
    if (path == null) return null;
    emit(state.copyWith(submitting: true));
    final result = await _repository.submitSelfie(path);
    if (isClosed) return result.toNullable();
    return result.fold<AccountVerification?>(
      (failure) {
        emit(state.copyWith(submitting: false, errorMessage: failure.message));
        return null;
      },
      (verification) {
        emit(state.copyWith(submitting: false, verification: verification));
        return verification;
      },
    );
  }
}
