// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserInfo _$UserInfoFromJson(Map<String, dynamic> json) => _UserInfo(
  id: (json['id'] as num).toInt(),
  email: json['email'] as String,
  username: json['username'] as String,
  role: json['role'] as String,
  isActive: json['is_active'] as bool,
  isBlocked: json['is_blocked'] as bool,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$UserInfoToJson(_UserInfo instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'username': instance.username,
  'role': instance.role,
  'is_active': instance.isActive,
  'is_blocked': instance.isBlocked,
  'created_at': instance.createdAt.toIso8601String(),
};

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  nickname: json['nickname'] as String?,
  birthDate: json['birth_date'] == null
      ? null
      : DateTime.parse(json['birth_date'] as String),
  gender: json['gender'] as String?,
  job: json['job'] as String?,
  hobbies: json['hobbies'] as String?,
  familyComposition: json['family_composition'] as String?,
  pets: json['pets'] as String?,
  country: json['country'] as String?,
  language: json['language'] as String?,
  memoryEnabled: json['memory_enabled'] as bool?,
  profileImageUrl: json['profile_image_url'] as String?,
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'nickname': instance.nickname,
      'birth_date': instance.birthDate?.toIso8601String(),
      'gender': instance.gender,
      'job': instance.job,
      'hobbies': instance.hobbies,
      'family_composition': instance.familyComposition,
      'pets': instance.pets,
      'country': instance.country,
      'language': instance.language,
      'memory_enabled': instance.memoryEnabled,
      'profile_image_url': instance.profileImageUrl,
    };

_PersonaSettings _$PersonaSettingsFromJson(Map<String, dynamic> json) =>
    _PersonaSettings(
      id: (json['id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      displayName: json['display_name'] as String,
      toneCode: json['tone_code'] as String,
      personalityCode: json['personality_code'] as String,
      depthCode: json['depth_code'] as String,
    );

Map<String, dynamic> _$PersonaSettingsToJson(_PersonaSettings instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'display_name': instance.displayName,
      'tone_code': instance.toneCode,
      'personality_code': instance.personalityCode,
      'depth_code': instance.depthCode,
    };

_TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) =>
    _TokenResponse(
      accessToken: json['access_token'] as String,
      tokenType: json['token_type'] as String,
      user: UserInfo.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TokenResponseToJson(_TokenResponse instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'token_type': instance.tokenType,
      'user': instance.user,
    };
