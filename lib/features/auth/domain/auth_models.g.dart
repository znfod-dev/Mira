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
  isActive: json['isActive'] as bool,
  isBlocked: json['isBlocked'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$UserInfoToJson(_UserInfo instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'username': instance.username,
  'role': instance.role,
  'isActive': instance.isActive,
  'isBlocked': instance.isBlocked,
  'createdAt': instance.createdAt.toIso8601String(),
};

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  id: (json['id'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  nickname: json['nickname'] as String?,
  birthDate: json['birthDate'] == null
      ? null
      : DateTime.parse(json['birthDate'] as String),
  gender: json['gender'] as String?,
  job: json['job'] as String?,
  hobbies: json['hobbies'] as String?,
  familyComposition: json['familyComposition'] as String?,
  pets: json['pets'] as String?,
  country: json['country'] as String?,
  profileImageUrl: json['profileImageUrl'] as String?,
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'nickname': instance.nickname,
      'birthDate': instance.birthDate?.toIso8601String(),
      'gender': instance.gender,
      'job': instance.job,
      'hobbies': instance.hobbies,
      'familyComposition': instance.familyComposition,
      'pets': instance.pets,
      'country': instance.country,
      'profileImageUrl': instance.profileImageUrl,
    };

_TokenResponse _$TokenResponseFromJson(Map<String, dynamic> json) =>
    _TokenResponse(
      accessToken: json['accessToken'] as String,
      tokenType: json['tokenType'] as String,
      user: UserInfo.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TokenResponseToJson(_TokenResponse instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'tokenType': instance.tokenType,
      'user': instance.user,
    };
