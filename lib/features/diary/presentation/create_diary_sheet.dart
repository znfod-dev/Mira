import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nana/features/diary/presentation/chat_notifier.dart';

class CreateDiarySheet extends ConsumerStatefulWidget {
  const CreateDiarySheet({super.key});

  @override
  ConsumerState<CreateDiarySheet> createState() => _CreateDiarySheetState();
}

class _CreateDiarySheetState extends ConsumerState<CreateDiarySheet> {
  final _titleController = TextEditingController();
  String _lengthType = 'normal';

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            '이 대화를 바탕으로 일기를 만들까요?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: '일기 제목',
              border: OutlineInputBorder(),
              hintText: '예: 즐거운 카페 나들이',
            ),
          ),
          const SizedBox(height: 20),
          const Text('일기 길이 선택'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('짧게'),
                selected: _lengthType == 'summary',
                onSelected: (val) => setState(() => _lengthType = 'summary'),
              ),
              ChoiceChip(
                label: const Text('보통'),
                selected: _lengthType == 'normal',
                onSelected: (val) => setState(() => _lengthType = 'normal'),
              ),
              ChoiceChip(
                label: const Text('길게'),
                selected: _lengthType == 'detailed',
                onSelected: (val) => setState(() => _lengthType = 'detailed'),
              ),
            ],
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () async {
              if (_titleController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('제목을 입력해주세요.')),
                );
                return;
              }
              try {
                final diary = await ref.read(chatProvider.notifier).createDiary(
                  _titleController.text.trim(),
                  _lengthType,
                );
                if (mounted) {
                  Navigator.pop(context, diary);
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('생성 실패: $e')),
                  );
                }
              }
            },
            child: const Text('생성하기'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
