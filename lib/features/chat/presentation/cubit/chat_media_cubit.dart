import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/domain/repositories/chat_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum ChatMediaTab { photos, links }

final class ChatMediaState extends Equatable {
  const ChatMediaState({
    this.status = LoadStatus.loading,
    this.media = const ChatMedia(),
    this.tab = ChatMediaTab.photos,
    this.errorMessage,
  });

  final LoadStatus status;
  final ChatMedia media;
  final ChatMediaTab tab;
  final String? errorMessage;

  ChatMediaState copyWith({LoadStatus? status, ChatMedia? media, ChatMediaTab? tab, String? errorMessage}) {
    return ChatMediaState(
      status: status ?? this.status,
      media: media ?? this.media,
      tab: tab ?? this.tab,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, media, tab, errorMessage];
}

/// CH06 · الصور والروابط المرسلة بالمحادثة.
class ChatMediaCubit extends Cubit<ChatMediaState> {
  ChatMediaCubit(this._repository, {required this.conversationId}) : super(const ChatMediaState());

  final ChatRepository _repository;
  final String conversationId;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getMedia(conversationId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (media) => emit(state.copyWith(status: LoadStatus.ready, media: media)),
    );
  }

  void selectTab(ChatMediaTab tab) => emit(state.copyWith(tab: tab));
}
