import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/notifications/domain/entities/app_notification.dart';
import 'package:etmam/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class NotificationsState extends Equatable {
  const NotificationsState({
    this.status = LoadStatus.loading,
    this.category = NotificationCategory.all,
    this.items = const [],
    this.unreadCounts = const {},
    this.errorMessage,
  });

  final LoadStatus status;
  final NotificationCategory category;
  final List<AppNotification> items;
  final Map<NotificationCategory, int> unreadCounts;
  final String? errorMessage;

  /// «عندك 5 إشعارات جديدة».
  int get unreadTotal => unreadCounts[NotificationCategory.all] ?? 0;

  int unreadIn(NotificationCategory category) => unreadCounts[category] ?? 0;

  NotificationsState copyWith({
    LoadStatus? status,
    NotificationCategory? category,
    List<AppNotification>? items,
    Map<NotificationCategory, int>? unreadCounts,
    String? errorMessage,
  }) {
    return NotificationsState(
      status: status ?? this.status,
      category: category ?? this.category,
      items: items ?? this.items,
      unreadCounts: unreadCounts ?? this.unreadCounts,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, category, items, unreadCounts, errorMessage];
}

/// NT01 / NT02 · الإشعارات: التابات، فتح إشعار (بيصير مقروء)، و«تحديد الكل كمقروء».
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._repository) : super(const NotificationsState());

  final NotificationsRepository _repository;

  /// بيمنع ردّ تاب قديم يغطّي على التاب الحالي لما يبدّل بسرعة.
  int _generation = 0;

  Future<void> load({bool silent = false}) async {
    final generation = ++_generation;
    if (!silent || state.items.isEmpty) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getNotifications(category: state.category);
    if (isClosed || generation != _generation) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: state.items.isEmpty ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (feed) => emit(state.copyWith(status: LoadStatus.ready, items: feed.items, unreadCounts: feed.unreadCounts)),
    );
  }

  Future<void> selectCategory(NotificationCategory category) async {
    if (category == state.category) return;
    emit(state.copyWith(category: category, items: const []));
    await load();
  }

  /// بيصير مقروء فوراً (والعدّادات بتنزل)، والطلب بيروح بالخلفية.
  Future<void> markRead(AppNotification notification) async {
    if (notification.read) return;
    final counts = Map.of(state.unreadCounts);
    for (final key in {NotificationCategory.all, notification.category}) {
      counts[key] = ((counts[key] ?? 0) - 1).clamp(0, 1 << 30);
    }
    emit(
      state.copyWith(
        items: [
          for (final item in state.items)
            if (item.id == notification.id) item.copyWith(read: true) else item,
        ],
        unreadCounts: counts,
      ),
    );
    await _repository.markRead(notification.id);
  }

  /// بيرجع false إذا فشل (وبترجع القائمة متل ما كانت).
  Future<bool> markAllRead() async {
    if (state.unreadTotal == 0) return true;
    final before = state;
    emit(
      state.copyWith(
        items: [
          for (final item in state.items)
            if (item.read) item else item.copyWith(read: true),
        ],
        unreadCounts: const {},
      ),
    );
    final result = await _repository.markAllRead();
    final error = result.fold((failure) => failure.message, (_) => null);
    if (error != null && !isClosed) emit(before.copyWith(errorMessage: error));
    return error == null;
  }
}
