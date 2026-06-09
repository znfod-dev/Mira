import 'package:mira/core/utils/secure_storage_service.dart';
import 'package:mira/features/auth/data/auth_repository.dart';
import 'package:mira/features/auth/domain/auth_models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  FutureOr<UserInfo?> build() async {
    return _initialize();
  }

  Future<UserInfo?> _initialize() async {
    final secureStorage = ref.read(secureStorageServiceProvider);
    final token = await secureStorage.getToken();

    if (token != null) {
      try {
        final authRepo = ref.read(authRepositoryProvider);
        // spec says parallel call for me and profile
        final results = await Future.wait([
          authRepo.getMe(),
          authRepo.getProfile(),
        ]);
        
        // results[0] is UserInfo, results[1] is UserProfile
        // we can store profile in a separate provider or handle it here
        return results[0] as UserInfo;
      } catch (e) {
        await secureStorage.deleteToken();
        return null;
      }
    }
    return null;
  }

  Future<void> login(String username, String password) async {
    state = const AsyncLoading();
    try {
      final authRepo = ref.read(authRepositoryProvider);
      final response = await authRepo.login(username, password);

      await ref.read(secureStorageServiceProvider).saveToken(response.accessToken);
      state = AsyncData(response.user);
    } catch (e, st) {
      state = AsyncError(e, st);
      rethrow;
    }
  }

  Future<void> signup({
    required String email,
    required String username,
    required String password,
    required String country,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final authRepo = ref.read(authRepositoryProvider);
      final response = await authRepo.signup(
        email: email,
        username: username,
        password: password,
        country: country,
      );
      
      await ref.read(secureStorageServiceProvider).saveToken(response.accessToken);
      return response.user;
    });
  }

  Future<void> logout() async {
    await ref.read(secureStorageServiceProvider).deleteToken();
    state = const AsyncData(null);
  }
}
