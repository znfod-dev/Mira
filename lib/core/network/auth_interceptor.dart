import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mira/core/utils/secure_storage_service.dart';
import 'package:mira/features/auth/presentation/auth_notifier.dart';
import 'package:mira/core/router/router.dart';

class AuthInterceptor extends Interceptor {
  final SecureStorageService _secureStorageService;
  final Ref _ref;

  AuthInterceptor(this._secureStorageService, this._ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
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
    // 로그인/회원가입 요청의 에러(예: 401 비번 틀림)는 토큰 만료가 아니므로
    // 인터셉터가 건드리지 않고 화면에서 직접 처리하도록 그대로 넘긴다.
    final path = err.requestOptions.path;
    if (path.contains('/auth/api/login') || path.contains('/auth/api/signup')) {
      handler.next(err);
      return;
    }

    final response = err.response;
    if (response != null) {
      final detail = response.data is Map ? response.data['detail'] : null;
      final errorCode = detail is Map ? detail['error_code'] : null;
      final message = detail is Map ? (detail['message'] ?? '오류가 발생했습니다.') : '오류가 발생했습니다.';

      // 401: 토큰 만료 → 로그아웃 후 /login (GoRouter redirect가 자동 처리)
      if (response.statusCode == 401 ||
          errorCode == 'AUTH_1005' ||
          errorCode == 'AUTH_1006') {
        await _secureStorageService.deleteToken();
        _ref.invalidate(authProvider);
        handler.next(err);
        return;
      }

      // 403 SUB_6003: 구독 결제 바텀시트
      if (response.statusCode == 403 && errorCode == 'SUB_6003') {
        _showSubscriptionBottomSheet();
        handler.next(err);
        return;
      }

      // 504/502 AI 타임아웃: 재시도 다이얼로그
      if (errorCode == 'AI_5001' || errorCode == 'AI_5002') {
        _showRetryDialog(err, handler);
        return;
      }

      // 404 등은 호출부(repository)가 직접 처리하는 정상 흐름일 수 있으므로
      // 전역 스낵바를 띄우지 않고 그대로 넘긴다. (예: 활성 대화 없음)
      if (response.statusCode == 404) {
        handler.next(err);
        return;
      }

      // 기타: Snackbar
      _showErrorSnackbar(message);
    }

    handler.next(err);
  }

  NavigatorState? get _navigator {
    try {
      final router = _ref.read(routerProvider);
      return router.routerDelegate.navigatorKey.currentState;
    } catch (_) {
      // dioProvider의 ref가 이미 dispose된 경우 등: 크래시 대신 무시
      return null;
    }
  }

  void _showSubscriptionBottomSheet() {
    final context = _navigator?.context;
    if (context == null) return;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const _SubscriptionBottomSheet(),
    );
  }

  void _showRetryDialog(DioException err, ErrorInterceptorHandler handler) {
    final context = _navigator?.context;
    if (context == null) {
      handler.next(err);
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('AI 응답 지연'),
        content: const Text('AI 서버 응답이 지연되고 있습니다. 다시 시도하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              handler.next(err);
            },
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              try {
                final dio = Dio();
                final response = await dio.fetch(err.requestOptions);
                handler.resolve(response);
              } catch (e) {
                handler.next(err);
              }
            },
            child: const Text('재시도'),
          ),
        ],
      ),
    );
  }

  void _showErrorSnackbar(String message) {
    final context = _navigator?.context;
    if (context == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }
}

class _SubscriptionBottomSheet extends StatelessWidget {
  const _SubscriptionBottomSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.workspace_premium, size: 48, color: Colors.amber),
          const SizedBox(height: 16),
          const Text(
            '프리미엄 기능',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            '이 기능은 프리미엄 구독자만 이용할 수 있습니다.\n구독하시면 더 많은 기능을 즐기실 수 있어요.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('구독하기', style: TextStyle(fontSize: 16)),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('나중에'),
          ),
        ],
      ),
    );
  }
}
