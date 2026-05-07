import 'package:dio/dio.dart';
import 'package:nana/core/network/auth_interceptor.dart';
import 'package:nana/core/utils/secure_storage_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_client.g.dart';

@riverpod
Dio dio(Ref ref) {
  final secureStorageService = ref.watch(secureStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      // Base URL should be defined in a constant or env file later.
      // Spec says Dio BaseOptions.baseUrl is {SERVER_HOST}
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );

  dio.interceptors.addAll([
    AuthInterceptor(secureStorageService),
    LogInterceptor(requestBody: true, responseBody: true),
  ]);

  return dio;
}
