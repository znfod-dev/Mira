import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('일기 상세'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _showDeleteConfirm(context),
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
            return Center(child: Text('일기를 불러올 수 없습니다: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('일기를 찾을 수 없습니다.'));
          }

          return _buildDiaryBody(snapshot.data!);
        },
      ),
    );
  }

  Widget _buildDiaryBody(DiaryEntry diary) {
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
            DateFormat('yyyy년 MM월 dd일').format(diary.entryDate),
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          if (diary.mood != null || diary.summary != null) _buildMoodCard(diary),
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
                label: const Text('관련 대화 보기'),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMoodCard(DiaryEntry diary) {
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
                  Text('AI 분석 감정: ${diary.mood}'),
                ],
              ),
            if (diary.mood != null && diary.summary != null) const SizedBox(height: 12),
            if (diary.summary != null)
              Text(
                '요약: ${diary.summary}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('일기 삭제'),
        content: const Text('이 일기를 정말로 삭제하시겠습니까?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('취소')),
          TextButton(
            onPressed: () async {
              // await ref.read(diaryRepositoryProvider).deleteDiary(widget.diaryId);
              if (context.mounted) {
                Navigator.pop(context);
                Navigator.pop(context);
              }
            },
            child: const Text('삭제', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
