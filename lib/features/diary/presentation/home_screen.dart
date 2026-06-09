import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mira/core/i18n/app_localization.dart';
import 'package:mira/features/diary/data/diary_repository.dart';
import 'package:mira/features/diary/domain/diary_models.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S(ref.watch(localeProvider));
    return Scaffold(
      appBar: AppBar(
        title: Text(s.appTitle),
      ),
      body: FutureBuilder<DiaryListResponse>(
        future: ref.read(diaryRepositoryProvider).getDiaries(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('${s.error}: ${snapshot.error}'));
          }

          final diaries = snapshot.data?.entries ?? [];

          if (diaries.isEmpty) {
            return Center(
              child: Text(s.emptyDiary),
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
                    '${s.shortDate(diary.entryDate)} | ${diary.mood ?? ""}',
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
