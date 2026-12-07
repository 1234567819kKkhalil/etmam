import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';

abstract interface class ChatRepository {
  /// CH01 · المحادثات حسب التاب والبحث، مع «متصلين الآن».
  ResultFuture<ChatsOverview> getChats({ChatsFilter filter = ChatsFilter.all, String query = ''});

  /// بيفتح محادثة مع [userId] (أو بيرجع الموجودة). مع [listing] بتبدأ بكرت الإعلان (CHD01).
  ResultFuture<Conversation> openConversation(String userId, {ChatListingRef? listing});

  ResultFuture<List<ChatMessage>> getMessages(String conversationId);

  ResultFuture<ChatMessage> sendText(String conversationId, String text);

  ResultFuture<ChatMessage> sendImage(String conversationId, String path);

  ResultFuture<void> markRead(String conversationId);

  ResultFuture<void> setPinned(String conversationId, {required bool pinned});

  ResultFuture<void> setArchived(String conversationId, {required bool archived});

  /// null = إلغاء الكتم.
  ResultFuture<void> mute(String conversationId, MuteDuration? duration);

  ResultFuture<void> delete(String conversationId);

  ResultFuture<void> block(String userId);

  ResultFuture<ChatMedia> getMedia(String conversationId);
}
