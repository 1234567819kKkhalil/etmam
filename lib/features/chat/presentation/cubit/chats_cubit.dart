import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/domain/repositories/chat_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class ChatsState extends Equatable {
  const ChatsState({
    this.status = LoadStatus.loading,
    this.filter = ChatsFilter.all,
    this.query = '',
    this.conversations = const [],
    this.online = const [],
    this.unreadTotal = 0,
    this.errorMessage,
  });

  final LoadStatus status;
  final ChatsFilter filter;
  final String query;
  final List<Conversation> conversations;
  final List<ChatUser> online;

  /// «عندك 4 رسائل جديدة» وعدّاد تاب «غير مقروءة».
  final int unreadTotal;
  final String? errorMessage;

  ChatsState copyWith({
    LoadStatus? status,
    ChatsFilter? filter,
    String? query,
    List<Conversation>? conversations,
    List<ChatUser>? online,
    int? unreadTotal,
    String? errorMessage,
  }) {
    return ChatsState(
      status: status ?? this.status,
      filter: filter ?? this.filter,
      query: query ?? this.query,
      conversations: conversations ?? this.conversations,
      online: online ?? this.online,
      unreadTotal: unreadTotal ?? this.unreadTotal,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, filter, query, conversations, online, unreadTotal, errorMessage];
}

/// CH01 · المحادثات: التابات (الكل، غير مقروءة، المؤرشفة)، البحث، و«متصلين الآن».
class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit(this._repository, {this.searchDelay = const Duration(milliseconds: 350)}) : super(const ChatsState());

  final ChatRepository _repository;
  final Duration searchDelay;
  Timer? _debounce;

  /// بيمنع ردّ طلب قديم يغطّي على أحدث (لما يبدّل التابات أو يكتب بسرعة).
  int _generation = 0;

  /// [silent]: تحديث بالخلفية (لما يرجع من محادثة) بدون سكلتون.
  Future<void> load({bool silent = false}) async {
    final generation = ++_generation;
    if (!silent || state.conversations.isEmpty) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getChats(filter: state.filter, query: state.query);
    if (isClosed || generation != _generation) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: state.conversations.isEmpty ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (overview) => emit(
        state.copyWith(
          status: LoadStatus.ready,
          conversations: overview.conversations,
          online: overview.online,
          unreadTotal: overview.unreadTotal,
        ),
      ),
    );
  }

  Future<void> setFilter(ChatsFilter filter) async {
    if (filter == state.filter) return;
    emit(state.copyWith(filter: filter, conversations: const []));
    await load();
  }

  void search(String query) {
    emit(state.copyWith(query: query));
    _debounce?.cancel();
    _debounce = Timer(searchDelay, () => unawaited(load(silent: true)));
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
