import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mira/core/i18n/app_localization.dart';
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
    _diaryFuture = ref.read(diaryRepositoryProvider).getDiaryDetail(widget.diaryId);
  }

  @override
  Widget build(BuildContext context) {
    final s = S(ref.watch(localeProvider));
    return Scaffold(
      appBar: AppBar(
        title: Text(s.diaryDetailTitle),
        actions: [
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
          Text(
            s.fullDate(diary.entryDate),
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          if (diary.mood != null || diary.summary != null)
            _buildMoodCard(s, diary),
          const SizedBox(height: 24),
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
              // await ref.read(diaryRepositoryProvider).deleteDiary(widget.diaryId);
              if (context.mounted) {
                Navigator.pop(context);
                Navigator.pop(context);
              }
            },
            child: Text(s.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
