import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mira/core/i18n/app_localization.dart';

class ManualDiaryWriteScreen extends ConsumerStatefulWidget {
  const ManualDiaryWriteScreen({super.key});

  @override
  ConsumerState<ManualDiaryWriteScreen> createState() =>
      _ManualDiaryWriteScreenState();
}

class _ManualDiaryWriteScreenState
    extends ConsumerState<ManualDiaryWriteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final s = S(ref.read(localeProvider));
    if (_titleController.text.trim().isEmpty ||
        _contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(s.enterTitleContent)));
      return;
    }

    setState(() => _isLoading = true);
    try {
      // final repo = ref.read(diaryRepositoryProvider);
      // Actual implementation might use a specific manual diary endpoint
      // For now we use a generic POST if available or mock the behavior
      // await repo.saveManualDiary(...)

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('${s.saveFailed}: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S(ref.watch(localeProvider));
    return Scaffold(
      appBar: AppBar(
        title: Text(s.writeDiaryTitle),
        actions: [
          IconButton(
            icon: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.check),
            onPressed: _isLoading ? null : _save,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              title: Text(s.selectDate),
              subtitle: Text(s.shortDate(_selectedDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                );
                if (date != null) setState(() => _selectedDate = date);
              },
            ),
            const Divider(),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: s.titleHint,
                border: InputBorder.none,
                hintStyle: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _contentController,
              maxLines: null,
              decoration: InputDecoration(
                hintText: s.contentHint,
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
