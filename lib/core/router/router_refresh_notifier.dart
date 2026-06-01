import 'package:flutter/foundation.dart';
import 'package:mira/features/auth/presentation/auth_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router_refresh_notifier.g.dart';

@riverpod
class RouterRefreshNotifier extends _$RouterRefreshNotifier
    implements Listenable {
  VoidCallback? _listener;

  @override
  void build() {
    ref.listen(authProvider, (_, _) {
      _listener?.call();
    });
  }

  @override
  void addListener(VoidCallback listener) {
    _listener = listener;
  }

  @override
  void removeListener(VoidCallback listener) {
    _listener = null;
  }
}
