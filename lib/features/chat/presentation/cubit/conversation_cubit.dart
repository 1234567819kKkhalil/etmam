import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/domain/repositories/chat_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// البحث جوا المحادثة (CH05): النتائج من الأحدث للأقدم، و[index] النتيجة الحالية.
final class ChatSearch extends Equatable {
  const ChatSearch({this.query = '', this.matches = const [], this.index = 0});

  final String query;

  /// أرقام الرسائل اللي فيها الكلمة.
  final List<String> matches;
  final int index;

  String? get current => matches.isEmpty ? null : matches[index];

  @override
  List<Object?> get props => [query, matches, index];
}

final class ConversationState extends Equatable {
  const ConversationState({
    this.status = LoadStatus.loading,
    this.conversation,
    this.messages = const [],
    this.search,
    this.errorMessage,
  });

  final LoadStatus status;
  final Conversation? conversation;
  final List<ChatMessage> messages;

  /// null = البحث مسكّر.
  final ChatSearch? search;
  final String? errorMessage;

  /// محادثة جديدة لسا ما كتب فيها المستخدم ولا رسالة (بتطلع الردود السريعة، CH02 و CHD01).
  bool get isFresh => messages.every((message) => !message.isMine || message.kind == MessageKind.listingCard);

  ConversationState copyWith({
    LoadStatus? status,
    Conversation? conversation,
    List<ChatMessage>? messages,
    ChatSearch? Function()? search,
    String? errorMessage,
  }) {
    return ConversationState(
      status: status ?? this.status,
      conversation: conversation ?? this.conversation,
      messages: messages ?? this.messages,
      search: search == null ? this.search : search(),
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, conversation, messages, search, errorMessage];
}

/// CH02 / CH03 / CHD01 / CHD02 · المحادثة: فتحها، الرسائل، الإرسال، البحث، وخيارات القائمة (CH04–CH11).
class ConversationCubit extends Cubit<ConversationState> {
  ConversationCubit(this._repository, {required this.userId, this.listing}) : super(const ConversationState());

  final ChatRepository _repository;
  final String userId;

  /// الإعلان اللي فتح منه المحادثة (CHD01).
  final ChatListingRef? listing;
  int _localId = 0;

  String? get _id => state.conversation?.id;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final opened = await _repository.openConversation(userId, listing: listing);
    if (isClosed) return;
    final conversation = opened.fold((_) => null, (conversation) => conversation);
    if (conversation == null) {
      final message = opened.fold((failure) => failure.message, (_) => null);
      emit(state.copyWith(status: LoadStatus.failure, errorMessage: message));
      return;
    }
    final messages = await _repository.getMessages(conversation.id);
    if (isClosed) return;
    messages.fold(
      (failure) =>
          emit(state.copyWith(status: LoadStatus.failure, conversation: conversation, errorMessage: failure.message)),
      (items) => emit(state.copyWith(status: LoadStatus.ready, conversation: conversation, messages: items)),
    );
    if (conversation.unread > 0) await _repository.markRead(conversation.id);
  }

  /// الرسالة بتطلع فوراً («بيتبعت»)، وبتتبدّل بنسخة السيرفر أو بتصير «فشل».
  Future<bool> sendText(String text) async {
    final id = _id;
    final body = text.trim();
    if (id == null || body.isEmpty) return false;
    final pending = ChatMessage(
      id: 'local-${++_localId}',
      kind: MessageKind.text,
      isMine: true,
      sentAt: DateTime.now(),
      text: body,
      status: MessageStatus.sending,
    );
    emit(state.copyWith(messages: [...state.messages, pending]));
    final result = await _repository.sendText(id, body);
    return _settle(pending, result.fold((_) => null, (message) => message));
  }

  Future<bool> sendImage(String path) async {
    final id = _id;
    if (id == null) return false;
    final pending = ChatMessage(
      id: 'local-${++_localId}',
      kind: MessageKind.image,
      isMine: true,
      sentAt: DateTime.now(),
      imageUrl: path,
      status: MessageStatus.sending,
    );
    emit(state.copyWith(messages: [...state.messages, pending]));
    final result = await _repository.sendImage(id, path);
    return _settle(pending, result.fold((_) => null, (message) => message));
  }

  bool _settle(ChatMessage pending, ChatMessage? sent) {
    if (isClosed) return sent != null;
    emit(
      state.copyWith(
        messages: [
          for (final message in state.messages)
            if (message.id == pending.id) sent ?? pending.copyWith(status: MessageStatus.failed) else message,
        ],
      ),
    );
    return sent != null;
  }

  /// إعادة إرسال رسالة نصية فشلت.
  Future<bool> retry(ChatMessage failed) {
    emit(state.copyWith(messages: state.messages.where((message) => message.id != failed.id).toList()));
    return failed.kind == MessageKind.image && failed.imageUrl != null
        ? sendImage(failed.imageUrl!)
        : sendText(failed.text);
  }

  // ---------------------------------------------------------------------------
  // CH05 · البحث
  // ---------------------------------------------------------------------------

  void openSearch() => emit(state.copyWith(search: () => const ChatSearch()));

  void closeSearch() => emit(state.copyWith(search: () => null));

  void search(String query) {
    final term = query.trim();
    final matches = term.isEmpty
        ? const <String>[]
        : [
            for (final message in state.messages.reversed)
              if (message.text.contains(term) || (message.listing?.title.contains(term) ?? false)) message.id,
          ];
    emit(
      state.copyWith(
        search: () => ChatSearch(query: query, matches: matches),
      ),
    );
  }

  /// [older]: للنتيجة الأقدم (السهم لفوق)، وإلا للأحدث.
  void moveSearch({required bool older}) {
    final search = state.search;
    if (search == null || search.matches.isEmpty) return;
    final next = (search.index + (older ? 1 : -1)).clamp(0, search.matches.length - 1);
    emit(
      state.copyWith(
        search: () => ChatSearch(query: search.query, matches: search.matches, index: next),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // CH04 · خيارات المحادثة
  // ---------------------------------------------------------------------------

  Future<bool> togglePin() =>
      _change((c) => c.copyWith(pinned: !c.pinned), (id, c) => _repository.setPinned(id, pinned: !c.pinned));

  /// [archived] = false للتراجع من التوست.
  Future<bool> archive({bool archived = true}) =>
      _change((c) => c.copyWith(archived: archived), (id, _) => _repository.setArchived(id, archived: archived));

  /// null = إلغاء الكتم.
  Future<bool> mute(MuteDuration? duration) => _change(
    (c) => c.copyWith(
      mutedForever: duration == MuteDuration.always,
      mutedUntil: () => duration?.duration == null ? null : DateTime.now().add(duration!.duration!),
    ),
    (id, _) => _repository.mute(id, duration),
  );

  Future<bool> delete() async {
    final id = _id;
    if (id == null) return false;
    final result = await _repository.delete(id);
    return _ok(result.fold((failure) => failure.message, (_) => null));
  }

  Future<bool> block() async {
    final result = await _repository.block(userId);
    return _ok(result.fold((failure) => failure.message, (_) => null));
  }

  /// بيغيّر المحادثة فوراً، وإذا فشل الطلب بيرجّعها.
  Future<bool> _change(
    Conversation Function(Conversation) apply,
    ResultFuture<void> Function(String id, Conversation before) request,
  ) async {
    final before = state.conversation;
    if (before == null) return false;
    emit(state.copyWith(conversation: apply(before)));
    final result = await request(before.id, before);
    final error = result.fold((failure) => failure.message, (_) => null);
    if (error != null && !isClosed) emit(state.copyWith(conversation: before, errorMessage: error));
    return error == null;
  }

  bool _ok(String? error) {
    if (error != null && !isClosed) emit(state.copyWith(errorMessage: error));
    return error == null;
  }
}
