import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
abstract class UserInfo with _$UserInfo {
  const factory UserInfo({
    required int id,
    required String email,
    required String username,
    required String role,      // "user" or "admin"
    required bool isActive,
    required bool isBlocked,
    required DateTime createdAt,
  }) = _UserInfo;

  factory UserInfo.fromJson(Map<String, dynamic> json) => _$UserInfoFromJson(json);
}

@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required int id,
    required int userId,
    String? nickname,
    DateTime? birthDate,
    String? gender,
    String? job,
    String? hobbies,
    String? familyComposition,
    String? pets,
    String? country,           // "KR", "VN", "US", "JP", "WW"
    String? language,          // "ko", "en", "ja", "vi", "zh"
    bool? memoryEnabled,       // 대화 기억 on/off
    String? profileImageUrl,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);
}

@freezed
abstract class PersonaSettings with _$PersonaSettings {
  const factory PersonaSettings({
    required int id,
    required int userId,
    required String displayName,
    required String toneCode,
    required String personalityCode,
    required String depthCode,
  }) = _PersonaSettings;

  factory PersonaSettings.fromJson(Map<String, dynamic> json) =>
      _$PersonaSettingsFromJson(json);
}

@freezed
abstract class TokenResponse with _$TokenResponse {
  const factory TokenResponse({
    required String accessToken,
    required String tokenType,
    required UserInfo user,
  }) = _TokenResponse;

  factory TokenResponse.fromJson(Map<String, dynamic> json) => _$TokenResponseFromJson(json);
}
