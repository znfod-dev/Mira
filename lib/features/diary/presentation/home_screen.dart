import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mira/features/diary/data/diary_repository.dart';
import 'package:mira/features/diary/domain/diary_models.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Overmind'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // ref.read(authNotifierProvider.notifier).logout();
            },
          ),
        ],
      ),
      body: FutureBuilder<DiaryListResponse>(
        future: ref.read(diaryRepositoryProvider).getDiaries(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('에러 발생: ${snapshot.error}'));
          }

          final diaries = snapshot.data?.entries ?? [];

          if (diaries.isEmpty) {
            return const Center(
              child: Text('AI와 대화를 나누고 첫 일기를 만들어보세요'),
            );
          }

          return ListView.builder(
            itemCount: diaries.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final diary = diaries[index];
              return Card(
                child: ListTile(
                  title: Text(diary.title),
                  subtitle: Text(
                    '${DateFormat('yyyy-MM-dd').format(diary.entryDate)} | ${diary.mood ?? ""}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/diary/detail/${diary.id}'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/chat'),
        child: const Icon(Icons.add_comment),
      ),
    );
  }
}
