import 'package:dio/dio.dart';
import 'package:nana/core/utils/secure_storage_service.dart';

class AuthInterceptor extends Interceptor {
  final SecureStorageService _secureStorageService;

  AuthInterceptor(this._secureStorageService);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // skip token for translation API
    if (options.path.contains('/translate/api')) {
      return handler.next(options);
    }

    final token = await _secureStorageService.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final response = err.response;
    if (response != null) {
      final detail = response.data['detail'];
      final errorCode = detail != null ? detail['error_code'] : null;

      // 401 Unauthorized: AUTH_1005, AUTH_1006
      if (response.statusCode == 401 ||
          errorCode == 'AUTH_1005' ||
          errorCode == 'AUTH_1006') {
        await _secureStorageService.deleteToken();
        // TODO: Trigger navigation to /login. 
        // This might need a custom event bus or a specific auth provider.
      }

      // 403 Forbidden: SUB_6003 (Premium feature restricted)
      if (response.statusCode == 403 && errorCode == 'SUB_6003') {
        // TODO: Call "Subscription Payment BottomSheet"
      }
      
      // 504/502 Timeout: AI_5001, AI_5002
      if (errorCode == 'AI_5001' || errorCode == 'AI_5002') {
        // TODO: Show retry dialog
      }
    }
    handler.next(err);
  }
}
