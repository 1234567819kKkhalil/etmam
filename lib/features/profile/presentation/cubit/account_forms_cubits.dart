import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/services/media_picker.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class EditProfileState extends Equatable {
  const EditProfileState({required this.country, this.avatarPath, this.saving = false, this.errorMessage});

  final Country country;

  /// صورة جديدة من الجهاز (لسا ما انحفظت).
  final String? avatarPath;
  final bool saving;
  final String? errorMessage;

  EditProfileState copyWith({Country? country, String? avatarPath, bool? saving, String? errorMessage}) =>
      EditProfileState(
        country: country ?? this.country,
        avatarPath: avatarPath ?? this.avatarPath,
        saving: saving ?? this.saving,
        errorMessage: errorMessage,
      );

  @override
  List<Object?> get props => [country, avatarPath, saving, errorMessage];
}

/// ST02 · البيانات الشخصية.
class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit(this._repository, this._picker, {required this.account})
    : super(EditProfileState(country: account.country));

  final AccountRepository _repository;
  final MediaPicker _picker;

  /// البيانات قبل التعديل.
  final MyAccount account;

  Future<void> pickAvatar() async {
    final file = await _picker.pickImage();
    if (file == null || isClosed) return;
    emit(state.copyWith(avatarPath: file.path));
  }

  void setCountry(Country country) => emit(state.copyWith(country: country));

  bool hasChanges({required String name, required String city, required String bio}) =>
      state.avatarPath != null ||
      state.country != account.country ||
      name.trim() != account.name ||
      city.trim() != account.city ||
      bio.trim() != account.bio;

  /// null إذا فشل (والرسالة بـ errorMessage).
  Future<MyAccount?> save({required String name, required String city, required String bio}) async {
    emit(state.copyWith(saving: true));
    final result = await _repository.updateProfile(
      ProfileUpdate(
        name: name.trim(),
        country: state.country,
        city: city.trim(),
        bio: bio.trim(),
        avatarPath: state.avatarPath,
      ),
    );
    if (isClosed) return result.toNullable();
    return result.fold<MyAccount?>(
      (failure) {
        emit(state.copyWith(saving: false, errorMessage: failure.message));
        return null;
      },
      (updated) {
        emit(state.copyWith(saving: false));
        return updated;
      },
    );
  }
}

enum PhoneChangeStep { enterNumber, sending, codeSent, verifying }

final class PhoneChangeState extends Equatable {
  const PhoneChangeState({this.step = PhoneChangeStep.enterNumber, this.challenge, this.errorMessage});

  final PhoneChangeStep step;
  final OtpChallenge? challenge;
  final String? errorMessage;

  bool get busy => step == PhoneChangeStep.sending || step == PhoneChangeStep.verifying;

  PhoneChangeState copyWith({PhoneChangeStep? step, OtpChallenge? challenge, String? errorMessage}) =>
      PhoneChangeState(step: step ?? this.step, challenge: challenge ?? this.challenge, errorMessage: errorMessage);

  @override
  List<Object?> get props => [step, challenge, errorMessage];
}

/// ST03 / ST17 · تغيير رقم الجوال برمز تحقق.
class PhoneChangeCubit extends Cubit<PhoneChangeState> {
  PhoneChangeCubit(this._repository) : super(const PhoneChangeState());

  final AccountRepository _repository;

  /// [phone]: دولي (+9665…). true إذا انبعت الرمز.
  Future<bool> send(String phone) async {
    emit(state.copyWith(step: PhoneChangeStep.sending));
    final result = await _repository.requestPhoneChange(phone);
    if (isClosed) return result.isRight();
    return result.fold<bool>(
      (failure) {
        emit(state.copyWith(step: PhoneChangeStep.enterNumber, errorMessage: failure.message));
        return false;
      },
      (challenge) {
        emit(state.copyWith(step: PhoneChangeStep.codeSent, challenge: challenge));
        return true;
      },
    );
  }

  /// الحساب بالرقم الجديد، أو null إذا الرمز غلط.
  Future<MyAccount?> confirm(String code) async {
    final challenge = state.challenge;
    if (challenge == null) return null;
    emit(state.copyWith(step: PhoneChangeStep.verifying));
    final result = await _repository.confirmPhoneChange(challengeId: challenge.id, code: code);
    if (isClosed) return result.toNullable();
    return result.fold<MyAccount?>(
      (failure) {
        emit(state.copyWith(step: PhoneChangeStep.codeSent, errorMessage: failure.message));
        return null;
      },
      (account) {
        emit(const PhoneChangeState());
        return account;
      },
    );
  }
}

final class SecurityState extends Equatable {
  const SecurityState({
    this.status = LoadStatus.loading,
    this.settings = const SecuritySettings(),
    this.savingPassword = false,
    this.errorMessage,
  });

  final LoadStatus status;
  final SecuritySettings settings;
  final bool savingPassword;
  final String? errorMessage;

  SecurityState copyWith({
    LoadStatus? status,
    SecuritySettings? settings,
    bool? savingPassword,
    String? errorMessage,
  }) {
    return SecurityState(
      status: status ?? this.status,
      settings: settings ?? this.settings,
      savingPassword: savingPassword ?? this.savingPassword,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, settings, savingPassword, errorMessage];
}

/// ST04 / ST16 · كلمة المرور والأمان.
class SecurityCubit extends Cubit<SecurityState> {
  SecurityCubit(this._repository) : super(const SecurityState());

  final AccountRepository _repository;

  Future<void> load() async {
    final result = await _repository.getSecurity();
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (settings) => emit(state.copyWith(status: LoadStatus.ready, settings: settings)),
    );
  }

  Future<bool> changePassword({required String current, required String password}) async {
    emit(state.copyWith(savingPassword: true));
    final result = await _repository.changePassword(current: current, password: password);
    if (isClosed) return result.isRight();
    final error = result.fold((failure) => failure.message, (_) => null);
    emit(state.copyWith(savingPassword: false, errorMessage: error));
    return error == null;
  }

  /// المفتاح بيتحرك فوراً، وإذا فشل بيرجع.
  Future<bool> setTwoFactor({required bool enabled}) =>
      _toggle(state.settings.copyWith(twoFactor: enabled), () => _repository.setTwoFactor(enabled: enabled));

  Future<bool> setBiometric({required bool enabled}) =>
      _toggle(state.settings.copyWith(biometric: enabled), () => _repository.setBiometric(enabled: enabled));

  Future<bool> signOutDevice(LoggedDevice device) => _toggle(
    state.settings.copyWith(devices: [...state.settings.devices]..remove(device)),
    () => _repository.signOutDevice(device.id),
  );

  Future<bool> _toggle(SecuritySettings optimistic, ResultFuture<SecuritySettings> Function() request) async {
    final before = state.settings;
    emit(state.copyWith(settings: optimistic));
    final result = await request();
    if (isClosed) return result.isRight();
    return result.fold<bool>(
      (failure) {
        emit(state.copyWith(settings: before, errorMessage: failure.message));
        return false;
      },
      (settings) {
        emit(state.copyWith(settings: settings));
        return true;
      },
    );
  }
}
