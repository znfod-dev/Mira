import 'package:dio/dio.dart';
import 'package:nana/core/network/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'translate_repository.g.dart';

@riverpod
TranslateRepository translateRepository(Ref ref) {
  final dio = ref.watch(dioProvider);
  return TranslateRepository(dio);
}

class TranslateRepository {
  final Dio _dio;

  TranslateRepository(this._dio);

  Future<List<String>> getSupportedLanguages() async {
    final response = await _dio.get('/translate/api/languages');
    return List<String>.from(response.data);
  }

  Future<String> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
    String provider = 'claude',
  }) async {
    final response = await _dio.post(
      '/translate/api/translate',
      data: {
        'text': text,
        'source_lang': sourceLang,
        'target_lang': targetLang,
        'provider': provider,
      },
    );
    return response.data['translated_text'];
  }
}
