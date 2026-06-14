import 'dart:io';
import 'package:dio/dio.dart';
import 'package:mira/core/network/dio_client.dart';
import 'package:mira/features/diary/domain/diary_models.dart';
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
        'start_date': ?startDate,
        'end_date': ?endDate,
        'limit': ?limit,
        'offset': ?offset,
      },
    );
    return DiaryListResponse.fromJson(response.data);
  }

  // GET /diary/api/diaries/{id}
  Future<DiaryEntry> getDiaryDetail(int id) async {
    final response = await _dio.get('/diary/api/diaries/$id');
    return DiaryEntry.fromJson(response.data);
  }

  // PATCH /diary/api/diaries/{id}
  Future<DiaryEntry> updateDiary(
    int id, {
    String? title,
    String? content,
    List<String>? tags,
    String? mood,
  }) async {
    final response = await _dio.patch(
      '/diary/api/diaries/$id',
      data: {
        'title': ?title,
        'content': ?content,
        'tags': ?tags,
        'mood': ?mood,
      },
    );
    return DiaryEntry.fromJson(response.data);
  }

  // DELETE /diary/api/diaries/{id}
  Future<void> deleteDiary(int id) async {
    await _dio.delete('/diary/api/diaries/$id');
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
    int? newImageId,
    int? focusImageId,
  }) async {
    final response = await _dio.post(
      '/diary/api/conversations/$conversationId/messages',
      data: {
        'content': content,
        'image_url': ?imageUrl,
        'new_image_id': ?newImageId,
        'focus_image_id': ?focusImageId,
      },
    );
    return AiMessageResponse.fromJson(response.data);
  }

  // POST /diary/api/images/upload
  Future<ImageUploadResponse> uploadImage(File file) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path),
    });
    final response = await _dio.post(
      '/diary/api/images/upload',
      data: formData,
    );
    return ImageUploadResponse.fromJson(response.data);
  }

  // POST /diary/api/conversations/{id}/photos/skip
  Future<List<PhotoQueueItem>> skipPendingPhotos(
    int conversationId,
    List<int> imageIds,
  ) async {
    final response = await _dio.post(
      '/diary/api/conversations/$conversationId/photos/skip',
      data: {'image_ids': imageIds},
    );
    return (response.data['photo_queue'] as List<dynamic>)
        .map((e) => PhotoQueueItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // POST /diary/api/conversations/{id}/photos/include-pending
  Future<List<PhotoQueueItem>> includePendingPhotos(
    int conversationId,
    List<int> imageIds,
  ) async {
    final response = await _dio.post(
      '/diary/api/conversations/$conversationId/photos/include-pending',
      data: {'image_ids': imageIds},
    );
    return (response.data['photo_queue'] as List<dynamic>)
        .map((e) => PhotoQueueItem.fromJson(e as Map<String, dynamic>))
        .toList();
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
