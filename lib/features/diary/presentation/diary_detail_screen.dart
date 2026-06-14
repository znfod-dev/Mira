import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mira/core/i18n/app_localization.dart';
import 'package:mira/core/network/dio_client.dart';
import 'package:mira/features/diary/data/diary_repository.dart';
import 'package:mira/features/diary/domain/diary_models.dart';

class DiaryDetailScreen extends ConsumerStatefulWidget {
  final int diaryId;

  const DiaryDetailScreen({required this.diaryId, super.key});

  @override
  ConsumerState<DiaryDetailScreen> createState() => _DiaryDetailScreenState();
}

class _DiaryDetailScreenState extends ConsumerState<DiaryDetailScreen> {
  late Future<DiaryEntry> _diaryFuture;

  @override
  void initState() {
    super.initState();
    _refreshDiary();
  }

  void _refreshDiary() {
    _diaryFuture = ref
        .read(diaryRepositoryProvider)
        .getDiaryDetail(widget.diaryId);
  }

  String _absoluteImageUrl(String url) {
    if (url.startsWith('http://') || url.startsWith('https://')) return url;
    return '${ref.read(dioProvider).options.baseUrl}$url';
  }

  @override
  Widget build(BuildContext context) {
    final s = S(ref.watch(localeProvider));
    return Scaffold(
      appBar: AppBar(
        title: Text(s.diaryDetailTitle),
        actions: [
          FutureBuilder<DiaryEntry>(
            future: _diaryFuture,
            builder: (context, snapshot) {
              return IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: snapshot.hasData
                    ? () => _showEditSheet(context, s, snapshot.data!)
                    : null,
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _showDeleteConfirm(context, s),
          ),
        ],
      ),
      body: FutureBuilder<DiaryEntry>(
        future: _diaryFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
                child: Text('${s.diaryLoadFailed}: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return Center(child: Text(s.diaryNotFound));
          }

          return _buildDiaryBody(s, snapshot.data!);
        },
      ),
    );
  }

  Widget _buildDiaryBody(S s, DiaryEntry diary) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            diary.title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                s.fullDate(diary.entryDate),
                style: const TextStyle(color: Colors.grey),
              ),
              _SourceBadge(source: diary.source),
            ],
          ),
          if (diary.tags?.isNotEmpty ?? false) ...[
            const SizedBox(height: 12),
            _buildTagChips(diary.tags!),
          ],
          const SizedBox(height: 16),
          if (diary.mood != null || diary.summary != null)
            _buildMoodCard(s, diary),
          const SizedBox(height: 24),
          if (diary.photos.isNotEmpty) ...[
            _buildPhotoGallery(diary.photos),
            const SizedBox(height: 24),
          ],
          Text(
            diary.content,
            style: const TextStyle(fontSize: 16, height: 1.6),
          ),
          const SizedBox(height: 40),
          if (diary.conversationId != null)
            Center(
              child: TextButton.icon(
                onPressed: () {
                  // TODO: Show conversation history
                },
                icon: const Icon(Icons.chat_bubble_outline),
                label: Text(s.viewConversation),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTagChips(List<String> tags) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final tag in tags)
          Chip(
            label: Text(tag),
            visualDensity: VisualDensity.compact,
          ),
      ],
    );
  }

  Widget _buildPhotoGallery(List<DiaryPhoto> photos) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 520;
        final crossAxisCount = isWide ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: photos.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.82,
          ),
          itemBuilder: (context, index) {
            final photo = photos[index];
            final imageUrl = _absoluteImageUrl(photo.imageUrl);
            return InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => _showPhotoPreview(context, photo),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => ColoredBox(
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: Icon(Icons.broken_image_outlined),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (photo.aiCaption?.isNotEmpty ?? false) ...[
                    const SizedBox(height: 4),
                    Text(
                      photo.aiCaption!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showPhotoPreview(BuildContext context, DiaryPhoto photo) {
    final imageUrl = _absoluteImageUrl(photo.imageUrl);
    showDialog(
      context: context,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: InteractiveViewer(
                minScale: 0.8,
                maxScale: 4,
                child: Image.network(imageUrl, fit: BoxFit.contain),
              ),
            ),
            if (photo.aiCaption?.isNotEmpty ?? false)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(photo.aiCaption!),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodCard(S s, DiaryEntry diary) {
    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (diary.mood != null)
              Row(
                children: [
                  const Icon(Icons.face, color: Colors.blue),
                  const SizedBox(width: 8),
                  Text('${s.aiMood}: ${diary.mood}'),
                ],
              ),
            if (diary.mood != null && diary.summary != null) const SizedBox(height: 12),
            if (diary.summary != null)
              Text(
                '${s.summary}: ${diary.summary}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context, S s) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.deleteDiaryTitle),
        content: Text(s.deleteDiaryMsg),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: Text(s.cancel)),
          TextButton(
            onPressed: () async {
              try {
                await ref.read(diaryRepositoryProvider).deleteDiary(widget.diaryId);
                if (!context.mounted) return;
                Navigator.pop(context);
                Navigator.pop(context);
              } catch (e) {
                if (!context.mounted) return;
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${s.error}: $e')),
                );
              }
            },
            child: Text(s.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showEditSheet(BuildContext context, S s, DiaryEntry diary) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _DiaryEditSheet(
        diary: diary,
        onSave: (title, content, tags) async {
          final updated = await ref.read(diaryRepositoryProvider).updateDiary(
                diary.id,
                title: title,
                content: content,
                tags: tags,
              );
          if (!mounted) return;
          setState(() {
            _diaryFuture = Future.value(updated);
          });
        },
      ),
    );
  }
}

class _SourceBadge extends ConsumerWidget {
  const _SourceBadge({required this.source});

  final String source;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S(ref.watch(localeProvider));
    final isPhoto = source == 'photo';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isPhoto ? Colors.green.shade50 : Colors.blueGrey.shade50,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isPhoto ? Colors.green.shade200 : Colors.blueGrey.shade200,
        ),
      ),
      child: Text(
        isPhoto ? s.photoDiary : s.chatDiary,
        style: TextStyle(
          fontSize: 12,
          color: isPhoto ? Colors.green.shade800 : Colors.blueGrey.shade700,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DiaryEditSheet extends ConsumerStatefulWidget {
  const _DiaryEditSheet({
    required this.diary,
    required this.onSave,
  });

  final DiaryEntry diary;
  final Future<void> Function(String title, String content, List<String> tags)
      onSave;

  @override
  ConsumerState<_DiaryEditSheet> createState() => _DiaryEditSheetState();
}

class _DiaryEditSheetState extends ConsumerState<_DiaryEditSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;
  late final TextEditingController _tagsController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.diary.title);
    _contentController = TextEditingController(text: widget.diary.content);
    _tagsController = TextEditingController(
      text: widget.diary.tags?.join(', ') ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  List<String> _parseTags() {
    return _tagsController.text
        .split(',')
        .map((tag) => tag.trim())
        .where((tag) => tag.isNotEmpty)
        .toList();
  }

  String? _validate(String title, String content, List<String> tags) {
    final s = S(ref.read(localeProvider));
    if (title.isEmpty) return s.enterTitle;
    if (content.isEmpty) return s.enterContent;
    if (tags.length > 10) return s.tagsMax;
    final tooLong = tags.where((tag) => tag.length > 30).toList();
    if (tooLong.isNotEmpty) return s.tagTooLong;
    return null;
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();
    final tags = _parseTags();
    final error = _validate(title, content, tags);
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    setState(() => _isSaving = true);
    try {
      await widget.onSave(title, content, tags);
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${S(ref.read(localeProvider)).saveFailed}: $e')),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S(ref.watch(localeProvider));
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              s.editDiary,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: s.titleHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _contentController,
              minLines: 8,
              maxLines: 16,
              decoration: InputDecoration(
                labelText: s.contentLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _tagsController,
              decoration: InputDecoration(
                labelText: s.tagsLabel,
                hintText: s.tagsHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _isSaving ? null : _save,
              icon: _isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(s.save),
            ),
          ],
        ),
      ),
    );
  }
}
