import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mira/core/i18n/app_localization.dart';
import 'package:mira/features/diary/domain/diary_models.dart';
import 'package:mira/features/diary/presentation/chat_notifier.dart';
import 'package:mira/features/diary/presentation/create_diary_sheet.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() async {
    final content = _messageController.text.trim();
    if (content.isEmpty) return;

    _messageController.clear();
    try {
      await ref.read(chatProvider.notifier).sendMessage(content);
      if (!mounted) return;
      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;
      final s = S(ref.read(localeProvider));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${s.sendFailed}: $e')),
      );
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void _showCreateDiarySheet() async {
    final diary = await showModalBottomSheet<DiaryEntry>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const CreateDiarySheet(),
    );

    if (diary != null && mounted) {
      context.pushReplacement('/diary/detail/${diary.id}');
    }
  }

  Widget _buildQualityHint(S s, List<MessageResponse> messages) {
    if (messages.isEmpty) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      color: Colors.amber[50],
      child: Text(
        s.qualityHint,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 12, color: Colors.amber),
      ),
    );
  }

  Widget _buildMessageList(List<MessageResponse> messages) {
    return Expanded(
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: messages.length,
        itemBuilder: (context, index) => _MessageBubble(message: messages[index]),
      ),
    );
  }

  Widget _buildInputBar(S s) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.image_outlined),
            onPressed: () {
              // TODO: Image picking and upload
            },
          ),
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: s.messageHint,
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: _sendMessage,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S(ref.watch(localeProvider));
    final chatState = ref.watch(chatProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.chatTitle),
        actions: [
          chatState.when(
            data: (conv) {
              const isSufficient = true;
              return TextButton(
                onPressed: isSufficient ? _showCreateDiarySheet : null,
                child: Text(
                  s.createDiary,
                  style: TextStyle(color: isSufficient ? null : Colors.grey),
                ),
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (err, stack) => const SizedBox.shrink(),
          ),
        ],
      ),
      body: chatState.when(
        data: (conversation) {
          final messages = conversation?.messages ?? [];
          return Column(
            children: [
              _buildQualityHint(s, messages),
              _buildMessageList(messages),
              _buildInputBar(s),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('${s.error}: $err')),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final MessageResponse message;

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == 'user';
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.7,
        ),
        decoration: BoxDecoration(
          color: isUser ? Colors.blue[100] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(message.content),
      ),
    );
  }
}
