import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mira/features/translate/data/translate_repository.dart';

class TranslateScreen extends ConsumerStatefulWidget {
  const TranslateScreen({super.key});

  @override
  ConsumerState<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends ConsumerState<TranslateScreen> {
  final _inputController = TextEditingController();
  String _sourceLang = 'ko';
  String _targetLang = 'en';
  String _result = '';
  bool _isLoading = false;

  final List<String> _languages = ['ko', 'en', 'vi', 'ja', 'zh'];

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  Future<void> _translate() async {
    if (_inputController.text.trim().isEmpty) return;

    setState(() => _isLoading = true);
    try {
      final repo = ref.read(translateRepositoryProvider);
      final translated = await repo.translate(
        text: _inputController.text.trim(),
        sourceLang: _sourceLang,
        targetLang: _targetLang,
      );
      setState(() => _result = translated);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('번역 실패: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _swapLanguages() {
    setState(() {
      final temp = _sourceLang;
      _sourceLang = _targetLang;
      _targetLang = temp;
    });
  }

  Widget _buildLanguageSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: DropdownButtonFormField<String>(
            initialValue: _sourceLang,
            items: _languages
                .map((l) => DropdownMenuItem(value: l, child: Text(l.toUpperCase())))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _sourceLang = val);
            },
            decoration: const InputDecoration(labelText: '출발어'),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.swap_horiz),
          onPressed: _swapLanguages,
        ),
        Expanded(
          child: DropdownButtonFormField<String>(
            initialValue: _targetLang,
            items: _languages
                .map((l) => DropdownMenuItem(value: l, child: Text(l.toUpperCase())))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _targetLang = val);
            },
            decoration: const InputDecoration(labelText: '도착어'),
          ),
        ),
      ],
    );
  }

  Widget _buildResult() {
    if (_result.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        const Text('번역 결과', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300] ?? Colors.grey),
          ),
          child: Text(_result),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('번역')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildLanguageSelector(),
            const SizedBox(height: 20),
            TextField(
              controller: _inputController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: '번역할 내용을 입력하세요...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _translate,
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('번역하기'),
            ),
            _buildResult(),
          ],
        ),
      ),
    );
  }
}
