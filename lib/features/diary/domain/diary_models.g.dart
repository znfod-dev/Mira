// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageResponse _$MessageResponseFromJson(Map<String, dynamic> json) =>
    _MessageResponse(
      id: (json['id'] as num).toInt(),
      role: json['role'] as String,
      content: json['content'] as String,
      imageUrl: json['image_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$MessageResponseToJson(_MessageResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'content': instance.content,
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt.toIso8601String(),
    };

_ConversationResponse _$ConversationResponseFromJson(
  Map<String, dynamic> json,
) => _ConversationResponse(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  entryDate: DateTime.parse(json['entry_date'] as String),
  startedAt: DateTime.parse(json['started_at'] as String),
  endedAt: json['ended_at'] == null
      ? null
      : DateTime.parse(json['ended_at'] as String),
  status: json['status'] as String,
  messages:
      (json['messages'] as List<dynamic>?)
          ?.map((e) => MessageResponse.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ConversationResponseToJson(
  _ConversationResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'entry_date': instance.entryDate.toIso8601String(),
  'started_at': instance.startedAt.toIso8601String(),
  'ended_at': instance.endedAt?.toIso8601String(),
  'status': instance.status,
  'messages': instance.messages,
};

_ConversationQualityInfo _$ConversationQualityInfoFromJson(
  Map<String, dynamic> json,
) => _ConversationQualityInfo(
  isSufficient: json['is_sufficient'] as bool,
  qualityLevel: json['quality_level'] as String,
  userMessageCount: (json['user_message_count'] as num).toInt(),
  totalUserContentLength: (json['total_user_content_length'] as num).toInt(),
  avgUserMessageLength: (json['avg_user_message_length'] as num).toDouble(),
  feedbackMessage: json['feedback_message'] as String,
);

Map<String, dynamic> _$ConversationQualityInfoToJson(
  _ConversationQualityInfo instance,
) => <String, dynamic>{
  'is_sufficient': instance.isSufficient,
  'quality_level': instance.qualityLevel,
  'user_message_count': instance.userMessageCount,
  'total_user_content_length': instance.totalUserContentLength,
  'avg_user_message_length': instance.avgUserMessageLength,
  'feedback_message': instance.feedbackMessage,
};

_AiMessageResponse _$AiMessageResponseFromJson(Map<String, dynamic> json) =>
    _AiMessageResponse(
      messageId: (json['message_id'] as num).toInt(),
      content: json['content'] as String,
      imageUrl: json['image_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      qualityInfo: json['quality_info'] == null
          ? null
          : ConversationQualityInfo.fromJson(
              json['quality_info'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AiMessageResponseToJson(_AiMessageResponse instance) =>
    <String, dynamic>{
      'message_id': instance.messageId,
      'content': instance.content,
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt.toIso8601String(),
      'quality_info': instance.qualityInfo,
    };

_DiaryEntry _$DiaryEntryFromJson(Map<String, dynamic> json) => _DiaryEntry(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  title: json['title'] as String,
  content: json['content'] as String,
  entryDate: DateTime.parse(json['entry_date'] as String),
  lengthType: json['length_type'] as String,
  conversationId: (json['conversation_id'] as num?)?.toInt(),
  mood: json['mood'] as String?,
  summary: json['summary'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$DiaryEntryToJson(_DiaryEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'title': instance.title,
      'content': instance.content,
      'entry_date': instance.entryDate.toIso8601String(),
      'length_type': instance.lengthType,
      'conversation_id': instance.conversationId,
      'mood': instance.mood,
      'summary': instance.summary,
      'created_at': instance.createdAt.toIso8601String(),
    };

_DiaryListResponse _$DiaryListResponseFromJson(Map<String, dynamic> json) =>
    _DiaryListResponse(
      entries: (json['entries'] as List<dynamic>)
          .map((e) => DiaryEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$DiaryListResponseToJson(_DiaryListResponse instance) =>
    <String, dynamic>{'entries': instance.entries, 'total': instance.total};
