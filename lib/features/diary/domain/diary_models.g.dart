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
      imageUrl: json['imageUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$MessageResponseToJson(_MessageResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'content': instance.content,
      'imageUrl': instance.imageUrl,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_ConversationResponse _$ConversationResponseFromJson(
  Map<String, dynamic> json,
) => _ConversationResponse(
  id: (json['id'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  entryDate: DateTime.parse(json['entryDate'] as String),
  startedAt: DateTime.parse(json['startedAt'] as String),
  endedAt: json['endedAt'] == null
      ? null
      : DateTime.parse(json['endedAt'] as String),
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
  'userId': instance.userId,
  'entryDate': instance.entryDate.toIso8601String(),
  'startedAt': instance.startedAt.toIso8601String(),
  'endedAt': instance.endedAt?.toIso8601String(),
  'status': instance.status,
  'messages': instance.messages,
};

_ConversationQualityInfo _$ConversationQualityInfoFromJson(
  Map<String, dynamic> json,
) => _ConversationQualityInfo(
  isSufficient: json['isSufficient'] as bool,
  qualityLevel: json['qualityLevel'] as String,
  userMessageCount: (json['userMessageCount'] as num).toInt(),
  totalUserContentLength: (json['totalUserContentLength'] as num).toInt(),
  avgUserMessageLength: (json['avgUserMessageLength'] as num).toDouble(),
  feedbackMessage: json['feedbackMessage'] as String,
);

Map<String, dynamic> _$ConversationQualityInfoToJson(
  _ConversationQualityInfo instance,
) => <String, dynamic>{
  'isSufficient': instance.isSufficient,
  'qualityLevel': instance.qualityLevel,
  'userMessageCount': instance.userMessageCount,
  'totalUserContentLength': instance.totalUserContentLength,
  'avgUserMessageLength': instance.avgUserMessageLength,
  'feedbackMessage': instance.feedbackMessage,
};

_AiMessageResponse _$AiMessageResponseFromJson(Map<String, dynamic> json) =>
    _AiMessageResponse(
      messageId: (json['messageId'] as num).toInt(),
      content: json['content'] as String,
      imageUrl: json['imageUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      qualityInfo: json['qualityInfo'] == null
          ? null
          : ConversationQualityInfo.fromJson(
              json['qualityInfo'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AiMessageResponseToJson(_AiMessageResponse instance) =>
    <String, dynamic>{
      'messageId': instance.messageId,
      'content': instance.content,
      'imageUrl': instance.imageUrl,
      'createdAt': instance.createdAt.toIso8601String(),
      'qualityInfo': instance.qualityInfo,
    };

_DiaryEntry _$DiaryEntryFromJson(Map<String, dynamic> json) => _DiaryEntry(
  id: (json['id'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  title: json['title'] as String,
  content: json['content'] as String,
  entryDate: DateTime.parse(json['entryDate'] as String),
  lengthType: json['lengthType'] as String,
  conversationId: (json['conversationId'] as num?)?.toInt(),
  mood: json['mood'] as String?,
  summary: json['summary'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$DiaryEntryToJson(_DiaryEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'content': instance.content,
      'entryDate': instance.entryDate.toIso8601String(),
      'lengthType': instance.lengthType,
      'conversationId': instance.conversationId,
      'mood': instance.mood,
      'summary': instance.summary,
      'createdAt': instance.createdAt.toIso8601String(),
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
