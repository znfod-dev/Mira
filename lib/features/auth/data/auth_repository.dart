import 'package:dio/dio.dart';
import 'package:mira/core/network/dio_client.dart';
import 'package:mira/features/auth/domain/auth_models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repository.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) {
  final dio = ref.watch(dioProvider);
  return AuthRepository(dio);
}

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  Future<TokenResponse> login(String username, String password) async {
    final response = await _dio.post(
      '/auth/api/login',
      data: {
        'username': username,
        'password': password,
      },
    );
    return TokenResponse.fromJson(response.data);
  }

  Future<TokenResponse> signup({
    required String email,
    required String username,
    required String password,
    required String country,
  }) async {
    final response = await _dio.post(
      '/auth/api/signup',
      data: {
        'email': email,
        'username': username,
        'password': password,
        'country': country,
      },
    );
    return TokenResponse.fromJson(response.data);
  }

  Future<UserInfo> getMe() async {
    final response = await _dio.get('/auth/api/me');
    return UserInfo.fromJson(response.data);
  }

  Future<UserProfile> getProfile() async {
    final response = await _dio.get('/auth/api/profile');
    return UserProfile.fromJson(response.data);
  }

  Future<PersonaSettings> getPersona() async {
    final response = await _dio.get('/auth/api/persona');
    return PersonaSettings.fromJson(response.data);
  }

  Future<PersonaSettings> updatePersona(Map<String, dynamic> data) async {
    final response = await _dio.put('/auth/api/persona', data: data);
    return PersonaSettings.fromJson(response.data);
  }

  /// 프로필 부분 업데이트 (제공된 필드만). 예: {'memory_enabled': false}, {'language': 'ko'}
  Future<UserProfile> updateProfile(Map<String, dynamic> data) async {
    final response = await _dio.put('/auth/api/profile', data: data);
    return UserProfile.fromJson(response.data);
  }
}
