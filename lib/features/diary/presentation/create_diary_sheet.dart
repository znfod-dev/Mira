import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mira/core/i18n/app_localization.dart';
import 'package:mira/features/diary/presentation/chat_notifier.dart';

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
    final s = S(ref.watch(localeProvider));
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
          Text(
            s.createDiaryQ,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              labelText: s.diaryTitle,
              border: const OutlineInputBorder(),
              hintText: s.diaryTitleHint,
            ),
          ),
          const SizedBox(height: 20),
          Text(s.diaryLength),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: Text(s.lengthShort),
                selected: _lengthType == 'summary',
                onSelected: (val) => setState(() => _lengthType = 'summary'),
              ),
              ChoiceChip(
                label: Text(s.lengthNormal),
                selected: _lengthType == 'normal',
                onSelected: (val) => setState(() => _lengthType = 'normal'),
              ),
              ChoiceChip(
                label: Text(s.lengthLong),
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
                  SnackBar(content: Text(s.enterTitle)),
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
                    SnackBar(content: Text('${s.createFailed}: $e')),
                  );
                }
              }
            },
            child: Text(s.create),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
