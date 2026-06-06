import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:mira/core/network/auth_interceptor.dart';
import 'package:mira/core/utils/secure_storage_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_client.g.dart';

@riverpod
Dio dio(Ref ref) {
  final secureStorageService = ref.watch(secureStorageServiceProvider);

  final baseUrl = kIsWeb
      ? 'http://localhost:8000'
      : (Platform.isAndroid ? 'http://10.0.2.2:8000' : 'http://localhost:8000');

  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );

  dio.interceptors.addAll([
    AuthInterceptor(secureStorageService, ref),
    LogInterceptor(requestBody: true, responseBody: true),
  ]);

  return dio;
}
