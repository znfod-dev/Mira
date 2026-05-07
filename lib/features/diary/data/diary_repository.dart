import 'dart:io';
import 'package:dio/dio.dart';
import 'package:nana/core/network/dio_client.dart';
import 'package:nana/features/diary/domain/diary_models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'diary_repository.g.dart';

@riverpod
DiaryRepository diaryRepository(Ref ref) {
  final dio = ref.watch(dioProvider);
  return DiaryRepository(dio);
}

class DiaryRepository {
  final Dio _dio;

  DiaryRepository(this._dio);

  // GET /diary/api/diaries
  Future<DiaryListResponse> getDiaries({
    String? startDate,
    String? endDate,
    int? limit,
    int? offset,
  }) async {
    final response = await _dio.get(
      '/diary/api/diaries',
      queryParameters: {
        if (startDate != null) 'start_date': startDate,
        if (endDate != null) 'end_date': endDate,
        if (limit != null) 'limit': limit,
        if (offset != null) 'offset': offset,
      },
    );
    return DiaryListResponse.fromJson(response.data);
  }

  // GET /diary/api/diaries/{id}
  Future<DiaryEntry> getDiaryDetail(int id) async {
    final response = await _dio.get('/diary/api/diaries/$id');
    return DiaryEntry.fromJson(response.data);
  }

  // GET /diary/api/conversations/active
  Future<ConversationResponse?> getActiveConversation(String entryDate) async {
    try {
      final response = await _dio.get(
        '/diary/api/conversations/active',
        queryParameters: {'entry_date': entryDate},
      );
      if (response.statusCode == 204) return null;
      return ConversationResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  // POST /diary/api/conversations
  Future<ConversationResponse> startConversation(String entryDate) async {
    final response = await _dio.post(
      '/diary/api/conversations',
      data: {'entry_date': entryDate},
    );
    return ConversationResponse.fromJson(response.data);
  }

  // POST /diary/api/conversations/{id}/messages
  Future<AiMessageResponse> sendMessage(
    int conversationId, {
    required String content,
    String? imageUrl,
  }) async {
    final response = await _dio.post(
      '/diary/api/conversations/$conversationId/messages',
      data: {
        'content': content,
        if (imageUrl != null) 'image_url': imageUrl,
      },
    );
    return AiMessageResponse.fromJson(response.data);
  }

  // POST /diary/api/images/upload
  Future<String> uploadImage(File file) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path),
    });
    final response = await _dio.post(
      '/diary/api/images/upload',
      data: formData,
    );
    return response.data['image_url'];
  }

  // POST /diary/api/conversations/{id}/complete
  Future<void> completeConversation(int conversationId) async {
    await _dio.post('/diary/api/conversations/$conversationId/complete');
  }

  // POST /diary/api/diaries
  Future<DiaryEntry> createDiary(
    int conversationId, {
    required String title,
    required String lengthType,
  }) async {
    final response = await _dio.post(
      '/diary/api/diaries',
      queryParameters: {'conversation_id': conversationId},
      data: {'title': title, 'length_type': lengthType},
    );
    return DiaryEntry.fromJson(response.data);
  }
}
