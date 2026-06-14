import 'package:freezed_annotation/freezed_annotation.dart';

part 'diary_models.freezed.dart';
part 'diary_models.g.dart';

@freezed
abstract class MessageResponse with _$MessageResponse {
  const factory MessageResponse({
    required int id,
    required String role,
    required String content,
    String? imageUrl,
    int? imageId,
    required DateTime createdAt,
  }) = _MessageResponse;

  factory MessageResponse.fromJson(Map<String, dynamic> json) => _$MessageResponseFromJson(json);
}

@freezed
abstract class PhotoQueueItem with _$PhotoQueueItem {
  const factory PhotoQueueItem({
    required int id,
    required int imageId,
    String? imageUrl,
    required String status,
    int? similarGroup,
  }) = _PhotoQueueItem;

  factory PhotoQueueItem.fromJson(Map<String, dynamic> json) =>
      _$PhotoQueueItemFromJson(json);
}

@freezed
abstract class ConversationResponse with _$ConversationResponse {
  const factory ConversationResponse({
    required int id,
    required int userId,
    required DateTime entryDate,
    required DateTime startedAt,
    DateTime? endedAt,
    required String status,
    @Default([]) List<MessageResponse> messages,
  }) = _ConversationResponse;

  factory ConversationResponse.fromJson(Map<String, dynamic> json) => _$ConversationResponseFromJson(json);
}

@freezed
abstract class ConversationQualityInfo with _$ConversationQualityInfo {
  const factory ConversationQualityInfo({
    required bool isSufficient,
    required String qualityLevel,  // "insufficient" | "minimal" | "good" | "excellent"
    required int userMessageCount,
    required int totalUserContentLength,
    required double avgUserMessageLength,
    required String feedbackMessage,
  }) = _ConversationQualityInfo;

  factory ConversationQualityInfo.fromJson(Map<String, dynamic> json) =>
      _$ConversationQualityInfoFromJson(json);
}

@freezed
abstract class AiMessageResponse with _$AiMessageResponse {
  const factory AiMessageResponse({
    required int messageId,
    required String content,
    String? imageUrl,
    required DateTime createdAt,
    ConversationQualityInfo? qualityInfo,
    int? currentFocusImageId,
    @Default([]) List<PhotoQueueItem> photoQueue,
  }) = _AiMessageResponse;

  factory AiMessageResponse.fromJson(Map<String, dynamic> json) =>
      _$AiMessageResponseFromJson(json);
}

@freezed
abstract class ImageUploadResponse with _$ImageUploadResponse {
  const factory ImageUploadResponse({
    required int imageId,
    required String imageUrl,
    String? message,
  }) = _ImageUploadResponse;

  factory ImageUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$ImageUploadResponseFromJson(json);
}

@freezed
abstract class DiaryPhoto with _$DiaryPhoto {
  const factory DiaryPhoto({
    required int imageId,
    required String imageUrl,
    required int sortOrder,
    String? aiCaption,
  }) = _DiaryPhoto;

  factory DiaryPhoto.fromJson(Map<String, dynamic> json) =>
      _$DiaryPhotoFromJson(json);
}

@freezed
abstract class DiaryEntry with _$DiaryEntry {
  const factory DiaryEntry({
    required int id,
    required int userId,
    required String title,
    required String content,
    required DateTime entryDate,
    required String lengthType,   // "summary" | "normal" | "detailed"
    int? conversationId,
    String? mood,                 // "긍정적" | "부정적" | "중립" | "복합적"
    String? summary,
    @Default('conversation') String source,
    List<String>? tags,
    @Default([]) List<DiaryPhoto> photos,
    @Default(0) int photoCount,
    required DateTime createdAt,
  }) = _DiaryEntry;

  factory DiaryEntry.fromJson(Map<String, dynamic> json) => _$DiaryEntryFromJson(json);
}

@freezed
abstract class DiaryListResponse with _$DiaryListResponse {
  const factory DiaryListResponse({
    required List<DiaryEntry> entries,
    required int total,
  }) = _DiaryListResponse;

  factory DiaryListResponse.fromJson(Map<String, dynamic> json) => _$DiaryListResponseFromJson(json);
}
