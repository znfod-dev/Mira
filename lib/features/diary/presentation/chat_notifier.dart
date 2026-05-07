import 'package:intl/intl.dart';
import 'package:nana/features/diary/data/diary_repository.dart';
import 'package:nana/features/diary/domain/diary_models.dart';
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

  Future<void> sendMessage(String content, {String? imageUrl}) async {
    final currentConversation = state.value;
    if (currentConversation == null) return;

    // optimistic update could be added here

    final repo = ref.read(diaryRepositoryProvider);
    await repo.sendMessage(
      currentConversation.id,
      content: content,
      imageUrl: imageUrl,
    );

    // Refresh conversation to get full message history and quality info
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    state = AsyncData(await repo.getActiveConversation(today));
  }

  Future<DiaryEntry> createDiary(String title, String lengthType) async {
    final currentConversation = state.value;
    if (currentConversation == null) throw Exception('No active conversation');

    final repo = ref.read(diaryRepositoryProvider);
    await repo.completeConversation(currentConversation.id);
    return await repo.createDiary(
      currentConversation.id,
      title: title,
      lengthType: lengthType,
    );
  }
}
