import 'dart:io';

import 'package:intl/intl.dart';
import 'package:mira/features/diary/data/diary_repository.dart';
import 'package:mira/features/diary/domain/diary_models.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'chat_notifier.g.dart';

@riverpod
class ChatNotifier extends _$ChatNotifier {
  @override
  FutureOr<ConversationResponse?> build() async {
    return _initialize();
  }

  Future<ConversationResponse?> _initialize() async {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final repo = ref.read(diaryRepositoryProvider);

    var conversation = await repo.getActiveConversation(today);
    conversation ??= await repo.startConversation(today);
    return conversation;
  }

  Future<AiMessageResponse?> sendMessage(
    String content, {
    String? imageUrl,
    int? newImageId,
    int? focusImageId,
  }) async {
    final currentConversation = state.value;
    if (currentConversation == null) return null;

    // optimistic update could be added here

    final repo = ref.read(diaryRepositoryProvider);
    final response = await repo.sendMessage(
      currentConversation.id,
      content: content,
      imageUrl: imageUrl,
      newImageId: newImageId,
      focusImageId: focusImageId,
    );

    // Refresh conversation to get full message history and quality info
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    state = AsyncData(await repo.getActiveConversation(today));
    return response;
  }

  Future<ImageUploadResponse> uploadImage(File file) async {
    return ref.read(diaryRepositoryProvider).uploadImage(file);
  }

  Future<List<PhotoQueueItem>> skipPendingPhotos(List<int> imageIds) async {
    final currentConversation = state.value;
    if (currentConversation == null) return [];
    return ref
        .read(diaryRepositoryProvider)
        .skipPendingPhotos(currentConversation.id, imageIds);
  }

  Future<List<PhotoQueueItem>> includePendingPhotos(List<int> imageIds) async {
    final currentConversation = state.value;
    if (currentConversation == null) return [];
    return ref
        .read(diaryRepositoryProvider)
        .includePendingPhotos(currentConversation.id, imageIds);
  }

  Future<DiaryEntry> createDiary(String title, String lengthType) async {
    final currentConversation = state.value;
    if (currentConversation == null) throw Exception('No active conversation');

    final repo = ref.read(diaryRepositoryProvider);
    return await repo.createDiary(
      currentConversation.id,
      title: title,
      lengthType: lengthType,
    );
  }
}
