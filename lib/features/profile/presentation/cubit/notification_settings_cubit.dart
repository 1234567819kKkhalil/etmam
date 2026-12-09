import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';
import 'package:etmam/features/profile/domain/repositories/seller_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class NotificationSettingsState extends Equatable {
  const NotificationSettingsState({
    this.status = LoadStatus.loading,
    this.settings = const NotificationSettings(),
    this.errorMessage,
  });

  final LoadStatus status;
  final NotificationSettings settings;
  final String? errorMessage;

  /// «كتم كل الإشعارات» بيطفّي باقي المفاتيح.
  bool get allMuted => settings.isOn(NotificationSetting.muteAll);

  NotificationSettingsState copyWith({
    LoadStatus? status,
    NotificationSettings? settings,
    String? errorMessage,
  }) {
    return NotificationSettingsState(
      status: status ?? this.status,
      settings: settings ?? this.settings,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, settings, errorMessage];
}

/// ST06 · الإشعارات. «مكتوم: 2 من 6» محسوبة من المتابَعين نفسهم (ST06B).
class NotificationSettingsCubit extends Cubit<NotificationSettingsState> {
  NotificationSettingsCubit(this._repository, this._sellers) : super(const NotificationSettingsState());

  final AccountRepository _repository;
  final SellerRepository _sellers;

  Future<void> load({bool silent = false}) async {
    if (!silent) emit(state.copyWith(status: LoadStatus.loading));
    final (settings, following) = await (_repository.getNotificationSettings(), _sellers.getFollowing()).wait;
    if (isClosed) return;
    settings.fold(
      (failure) => emit(
        state.copyWith(status: silent ? state.status : LoadStatus.failure, errorMessage: failure.message),
      ),
      (value) {
        final sellers = following.getOrElse((_) => const []);
        emit(
          state.copyWith(
            status: LoadStatus.ready,
            settings: following.isLeft()
                ? value
                : value.copyWith(
                    followingCount: sellers.length,
                    mutedSellers: sellers.where((seller) => !seller.notificationsOn).length,
                  ),
          ),
        );
      },
    );
  }

  /// المفتاح بيتحرك فوراً، وإذا فشل بيرجع.
  Future<bool> toggle(NotificationSetting setting, {required bool enabled}) async {
    final before = state.settings;
    emit(state.copyWith(settings: before.toggled(setting, on: enabled)));
    final result = await _repository.setNotification(setting, enabled: enabled);
    if (isClosed) return result.isRight();
    return result.fold<bool>(
      (failure) {
        emit(state.copyWith(settings: before, errorMessage: failure.message));
        return false;
      },
      // العدّادات من المتابَعين بتضل زي ما هي
      (settings) {
        emit(
          state.copyWith(
            settings: settings.copyWith(
              mutedSellers: state.settings.mutedSellers,
              followingCount: state.settings.followingCount,
            ),
          ),
        );
        return true;
      },
    );
  }
}
