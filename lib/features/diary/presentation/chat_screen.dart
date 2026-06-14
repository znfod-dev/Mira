import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mira/core/i18n/app_localization.dart';
import 'package:mira/core/network/dio_client.dart';
import 'package:mira/features/diary/domain/diary_models.dart';
import 'package:mira/features/diary/presentation/chat_notifier.dart';
import 'package:mira/features/diary/presentation/create_diary_sheet.dart';
import 'package:image_picker/image_picker.dart';

class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _imagePicker = ImagePicker();
  final List<ImageUploadResponse> _pendingUploads = [];
  List<PhotoQueueItem> _photoQueue = [];
  int? _focusImageId;
  bool _isUploading = false;
  bool _isSending = false;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String _absoluteImageUrl(String? url) {
    if (url == null || url.isEmpty) return '';
    if (url.startsWith('http://') || url.startsWith('https://')) return url;
    final baseUrl = ref.read(dioProvider).options.baseUrl;
    return '$baseUrl$url';
  }

  Future<File> _compressForUpload(XFile picked) async {
    final output = '${Directory.systemTemp.path}/mira_photo_${DateTime.now().microsecondsSinceEpoch}.jpg';
    final compressed = await FlutterImageCompress.compressAndGetFile(
      picked.path,
      output,
      minWidth: 1600,
      minHeight: 1600,
      quality: 82,
      format: CompressFormat.jpeg,
      keepExif: false,
    );
    return compressed == null ? File(picked.path) : File(compressed.path);
  }

  Future<void> _pickAndUploadImages() async {
    if (_isUploading) return;
    setState(() => _isUploading = true);
    try {
      final images = await _imagePicker.pickMultiImage(
        maxWidth: 2048,
        maxHeight: 2048,
        imageQuality: 95,
      );
      if (images.isEmpty) return;

      for (final image in images) {
        final compressed = await _compressForUpload(image);
        final uploaded = await ref.read(chatProvider.notifier).uploadImage(compressed);
        setState(() {
          _pendingUploads.add(uploaded);
          _focusImageId = uploaded.imageId;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text('${S(ref.read(localeProvider)).photoUploadFailed}: $e')),
      );
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  void _sendMessage() async {
    final content = _messageController.text.trim();
    if ((content.isEmpty && _pendingUploads.isEmpty && _focusImageId == null) ||
        _isSending) {
      return;
    }

    _messageController.clear();
    final uploadsToSend = List<ImageUploadResponse>.from(_pendingUploads);
    setState(() {
      _pendingUploads.clear();
      _isSending = true;
    });

    try {
      AiMessageResponse? lastResponse;
      if (uploadsToSend.isEmpty) {
        lastResponse = await ref.read(chatProvider.notifier).sendMessage(
              content,
              focusImageId: _focusImageId,
            );
      } else {
        for (var i = 0; i < uploadsToSend.length; i++) {
          final upload = uploadsToSend[i];
          lastResponse = await ref.read(chatProvider.notifier).sendMessage(
                i == 0 ? content : '',
                newImageId: upload.imageId,
                focusImageId: _focusImageId ?? upload.imageId,
              );
          _focusImageId = lastResponse?.currentFocusImageId ?? upload.imageId;
        }
      }
      if (lastResponse != null) {
        setState(() {
          _photoQueue = lastResponse!.photoQueue;
          _focusImageId = lastResponse.currentFocusImageId ?? _focusImageId;
        });
      }
      if (!mounted) return;
      _scrollToBottom();
    } catch (e) {
      setState(() {
        _pendingUploads.insertAll(0, uploadsToSend);
      });
      if (!mounted) return;
      final s = S(ref.read(localeProvider));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${s.sendFailed}: $e')),
      );
    } finally {
      if (mounted) setState(() => _isSending = false);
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
    final s = S(ref.read(localeProvider));
    if (_pendingUploads.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.sendPhotoFirst)),
      );
      return;
    }

    final pendingIds = _photoQueue
        .where((photo) => photo.status == 'pending')
        .map((photo) => photo.imageId)
        .toList();
    if (pendingIds.isNotEmpty) {
      final include = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(s.pendingPhotosTitle),
          content: Text(s.pendingPhotosMsg(pendingIds.length)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(s.excludePhotos),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(s.includePhotos),
            ),
          ],
        ),
      );
      if (include == null) return;
      final notifier = ref.read(chatProvider.notifier);
      final queue = include
          ? await notifier.includePendingPhotos(pendingIds)
          : await notifier.skipPendingPhotos(pendingIds);
      if (!mounted) return;
      setState(() => _photoQueue = queue);
    }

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

  Widget _buildPhotoQueue() {
    final items = [
      ..._photoQueue,
      ..._pendingUploads.map(
        (upload) => PhotoQueueItem(
          id: -upload.imageId,
          imageId: upload.imageId,
          imageUrl: upload.imageUrl,
          status: 'ready',
        ),
      ),
    ];
    if (items.isEmpty) return const SizedBox.shrink();

    IconData statusIcon(String status) {
      return switch (status) {
        'active' => Icons.chat_bubble_outline,
        'discussed' => Icons.check_circle_outline,
        'skipped' => Icons.skip_next_outlined,
        'ready' => Icons.upload_file_outlined,
        _ => Icons.hourglass_bottom,
      };
    }

    return SizedBox(
      height: 92,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final isFocused = _focusImageId == item.imageId || item.status == 'active';
          final url = _absoluteImageUrl(item.imageUrl);
          return InkWell(
            onTap: () => setState(() => _focusImageId = item.imageId),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 76,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isFocused ? Theme.of(context).colorScheme.primary : Colors.grey.shade300,
                  width: isFocused ? 2 : 1,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (url.isNotEmpty)
                    Image.network(url, fit: BoxFit.cover)
                  else
                    ColoredBox(color: Colors.grey.shade100),
                  Positioned(
                    right: 4,
                    bottom: 4,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Icon(
                        statusIcon(item.status),
                        size: 15,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  if (item.similarGroup != null)
                    Positioned(
                      left: 4,
                      top: 4,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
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
            onPressed: _isUploading ? null : _pickAndUploadImages,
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
            icon: _isSending
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.send),
            onPressed: _isSending ? null : _sendMessage,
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
              return TextButton(
                onPressed: _showCreateDiarySheet,
                child: Text(
                  s.createDiary,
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
              _buildPhotoQueue(),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (message.imageUrl != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    message.imageUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
            if (message.content.isNotEmpty) Text(message.content),
          ],
        ),
      ),
    );
  }
}
