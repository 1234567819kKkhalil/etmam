import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/chat/data/models/chat_models.dart';
import 'package:etmam/features/chat/domain/entities/chat.dart';

abstract interface class ChatRemoteDataSource {
  Future<ChatsOverview> getChats({ChatsFilter filter = ChatsFilter.all, String query = ''});

  Future<Conversation> openConversation(String userId, {ChatListingRef? listing});

  Future<List<ChatMessage>> getMessages(String conversationId);

  Future<ChatMessage> sendText(String conversationId, String text);

  Future<ChatMessage> sendImage(String conversationId, String path);

  Future<void> markRead(String conversationId);

  Future<void> setPinned(String conversationId, {required bool pinned});

  Future<void> setArchived(String conversationId, {required bool archived});

  Future<void> mute(String conversationId, MuteDuration? duration);

  Future<void> delete(String conversationId);

  Future<void> block(String userId);

  Future<ChatMedia> getMedia(String conversationId);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  ChatRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<ChatsOverview> getChats({ChatsFilter filter = ChatsFilter.all, String query = ''}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.chats,
      queryParameters: {
        'filter': filter.name,
        if (query.trim().isNotEmpty) 'q': query.trim(),
      },
    );
    return ChatModels.overview(response.data ?? const {});
  }

  @override
  Future<Conversation> openConversation(String userId, {ChatListingRef? listing}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.chats,
      data: {'user_id': userId, 'listing_id': ?listing?.id},
    );
    return ChatModels.conversation(_data(response.data));
  }

  @override
  Future<List<ChatMessage>> getMessages(String conversationId) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.chatMessages(conversationId));
    final list = response.data?['data'];
    return list is List ? list.whereType<Map<String, dynamic>>().map(ChatModels.message).toList() : const [];
  }

  @override
  Future<ChatMessage> sendText(String conversationId, String text) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.chatMessages(conversationId),
      data: {'type': 'text', 'text': text},
    );
    return ChatModels.message(_data(response.data));
  }

  @override
  Future<ChatMessage> sendImage(String conversationId, String path) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.chatMessages(conversationId),
      data: FormData.fromMap({'type': 'image', 'image': await MultipartFile.fromFile(path)}),
    );
    return ChatModels.message(_data(response.data));
  }

  @override
  Future<void> markRead(String conversationId) => _dio.post<void>(ApiEndpoints.chatRead(conversationId));

  @override
  Future<void> setPinned(String conversationId, {required bool pinned}) {
    final path = ApiEndpoints.chatPin(conversationId);
    return pinned ? _dio.post<void>(path) : _dio.delete<void>(path);
  }

  @override
  Future<void> setArchived(String conversationId, {required bool archived}) {
    final path = ApiEndpoints.chatArchive(conversationId);
    return archived ? _dio.post<void>(path) : _dio.delete<void>(path);
  }

  @override
  Future<void> mute(String conversationId, MuteDuration? duration) {
    final path = ApiEndpoints.chatMute(conversationId);
    return duration == null ? _dio.delete<void>(path) : _dio.post<void>(path, data: {'duration': duration.apiValue});
  }

  @override
  Future<void> delete(String conversationId) => _dio.delete<void>(ApiEndpoints.chat(conversationId));

  @override
  Future<void> block(String userId) => _dio.post<void>(ApiEndpoints.blockUser(userId));

  @override
  Future<ChatMedia> getMedia(String conversationId) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.chatMedia(conversationId));
    return ChatModels.media(_data(response.data));
  }

  static Map<String, dynamic> _data(Map<String, dynamic>? body) {
    final data = body ?? const <String, dynamic>{};
    return data['data'] as Map<String, dynamic>? ?? data;
  }
}
