import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/chat/data/datasources/chat_remote_data_source.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';
import 'package:etmam/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl(this._remote);

  final ChatRemoteDataSource _remote;

  @override
  ResultFuture<ChatsOverview> getChats({ChatsFilter filter = ChatsFilter.all, String query = ''}) =>
      safeCall(() => _remote.getChats(filter: filter, query: query));

  @override
  ResultFuture<Conversation> openConversation(String userId, {ChatListingRef? listing}) =>
      safeCall(() => _remote.openConversation(userId, listing: listing));

  @override
  ResultFuture<List<ChatMessage>> getMessages(String conversationId) =>
      safeCall(() => _remote.getMessages(conversationId));

  @override
  ResultFuture<ChatMessage> sendText(String conversationId, String text) =>
      safeCall(() => _remote.sendText(conversationId, text));

  @override
  ResultFuture<ChatMessage> sendImage(String conversationId, String path) =>
      safeCall(() => _remote.sendImage(conversationId, path));

  @override
  ResultFuture<void> markRead(String conversationId) => safeCall(() => _remote.markRead(conversationId));

  @override
  ResultFuture<void> setPinned(String conversationId, {required bool pinned}) =>
      safeCall(() => _remote.setPinned(conversationId, pinned: pinned));

  @override
  ResultFuture<void> setArchived(String conversationId, {required bool archived}) =>
      safeCall(() => _remote.setArchived(conversationId, archived: archived));

  @override
  ResultFuture<void> mute(String conversationId, MuteDuration? duration) =>
      safeCall(() => _remote.mute(conversationId, duration));

  @override
  ResultFuture<void> delete(String conversationId) => safeCall(() => _remote.delete(conversationId));

  @override
  ResultFuture<void> block(String userId) => safeCall(() => _remote.block(userId));

  @override
  ResultFuture<ChatMedia> getMedia(String conversationId) => safeCall(() => _remote.getMedia(conversationId));
}
