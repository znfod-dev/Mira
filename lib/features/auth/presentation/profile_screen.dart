import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mira/core/i18n/app_localization.dart';
import 'package:mira/features/auth/presentation/auth_notifier.dart';
import 'package:mira/features/auth/data/auth_repository.dart';
import 'package:mira/features/auth/domain/auth_models.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _personaNameController = TextEditingController();
  UserProfile? _profile;
  PersonaSettings? _persona;
  bool _loading = true;
  Object? _error;
  bool _savingMemory = false;
  bool _savingPersona = false;

  static const _toneCodes = ['polite', 'casual', 'soft', 'cheerful'];
  static const _personalityCodes = [
    'warm',
    'calm',
    'honest',
    'playful',
    'practical',
  ];
  static const _depthCodes = ['light', 'balanced', 'deep'];

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _personaNameController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final repo = ref.read(authRepositoryProvider);
      final profile = await repo.getProfile();
      final persona = await repo.getPersona();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _persona = persona;
        _personaNameController.text = persona.displayName;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  Future<void> _setMemoryEnabled(bool value) async {
    final s = S(ref.read(localeProvider));
    final isCurrentlyEnabled = _profile?.memoryEnabled ?? true;
    if (value && !isCurrentlyEnabled) {
      final accepted = await _confirmEnableMemory(s);
      if (accepted != true || !mounted) return;
    }

    setState(() => _savingMemory = true);
    try {
      final updated = await ref
          .read(authRepositoryProvider)
          .updateProfile({'memory_enabled': value});
      if (!mounted) return;
      setState(() {
        _profile = updated;
        _savingMemory = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _savingMemory = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('${s.error}: $e')));
    }
  }

  Future<void> _changeLanguage(AppLanguage lang) async {
    // 1. 앱(로컬) 언어 즉시 변경
    await ref.read(localeProvider.notifier).setLanguage(lang);
    // 2. 서버 프로필에도 저장 (메모리 언어 정확도). 실패해도 로컬 변경은 유지.
    try {
      final updated = await ref
          .read(authRepositoryProvider)
          .updateProfile({'language': lang.name});
      if (mounted) setState(() => _profile = updated);
    } catch (_) {
      // 서버 저장 실패는 조용히 무시 (다음 변경 때 다시 시도됨)
    }
  }

  String _toneLabel(S s, String code) {
    return switch (code) {
      'casual' => s.toneCasual,
      'soft' => s.toneSoft,
      'cheerful' => s.toneCheerful,
      _ => s.tonePolite,
    };
  }

  String _personalityLabel(S s, String code) {
    return switch (code) {
      'calm' => s.personalityCalm,
      'honest' => s.personalityHonest,
      'playful' => s.personalityPlayful,
      'practical' => s.personalityPractical,
      _ => s.personalityWarm,
    };
  }

  String _depthLabel(S s, String code) {
    return switch (code) {
      'light' => s.depthLight,
      'deep' => s.depthDeep,
      _ => s.depthBalanced,
    };
  }

  Future<bool> _updatePersonaField(Map<String, dynamic> data) async {
    final s = S(ref.read(localeProvider));
    setState(() => _savingPersona = true);
    try {
      final updated = await ref.read(authRepositoryProvider).updatePersona(data);
      if (!mounted) return false;
      setState(() {
        _persona = updated;
        _personaNameController.text = updated.displayName;
        _savingPersona = false;
      });
      return true;
    } catch (e) {
      if (!mounted) return false;
      setState(() => _savingPersona = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('${s.error}: $e')));
      return false;
    }
  }

  Future<void> _savePersonaName() async {
    final saved = await _updatePersonaField({
      'display_name': _personaNameController.text.trim(),
    });
    if (!mounted || !saved) return;
    final s = S(ref.read(localeProvider));
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(s.personaSaved)));
  }

  @override
  Widget build(BuildContext context) {
    final s = S(ref.watch(localeProvider));
    final user = ref.watch(authProvider).value;

    Widget body;
    if (user == null || _loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_error != null) {
      body = Center(child: Text('${s.profileLoadFailed}: $_error'));
    } else if (_profile == null) {
      body = Center(child: Text(s.profileLoadEmpty));
    } else {
      body = _buildProfileBody(s, user, _profile!);
    }

    return Scaffold(
      appBar: AppBar(title: Text(s.settingsTitle)),
      body: body,
    );
  }

  Widget _buildProfileBody(S s, UserInfo user, UserProfile profile) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAvatar(profile),
          const SizedBox(height: 24),
          _buildInfoTile(s.email, user.email),
          _buildInfoTile(s.username, user.username),
          _buildInfoTile(s.labelNickname, profile.nickname ?? s.notSet),
          _buildInfoTile(s.labelCountry, profile.country ?? s.notSet),
          _buildInfoTile(s.labelJob, profile.job ?? s.notSet),
          const SizedBox(height: 24),
          _buildLanguageSetting(s),
          const SizedBox(height: 16),
          if (_persona != null) ...[
            _buildPersonaSetting(s, _persona!),
            const SizedBox(height: 16),
          ],
          _buildMemorySetting(s, profile),
          const SizedBox(height: 24),
          _buildActionButtons(s),
        ],
      ),
    );
  }

  Widget _buildLanguageSetting(S s) {
    final currentLang = ref.watch(localeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(s.languageSetting,
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        DropdownButtonFormField<AppLanguage>(
          initialValue: currentLang,
          decoration: const InputDecoration(border: OutlineInputBorder()),
          items: AppLanguage.values
              .map((lang) => DropdownMenuItem(
                    value: lang,
                    child: Text(lang.label),
                  ))
              .toList(),
          onChanged: (lang) {
            if (lang != null) {
              _changeLanguage(lang);
            }
          },
        ),
      ],
    );
  }

  Widget _buildPersonaSetting(S s, PersonaSettings persona) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.personaSetting,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        Text(
          s.personaSettingDesc,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: _personaNameController,
                maxLength: 20,
                decoration: InputDecoration(
                  labelText: s.personaName,
                  border: const OutlineInputBorder(),
                  counterText: '',
                ),
                onSubmitted: (_) => _savePersonaName(),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filledTonal(
              onPressed: _savingPersona ? null : _savePersonaName,
              icon: _savingPersona
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              tooltip: s.personaSave,
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildPersonaDropdown(
          label: s.personaTone,
          value: persona.toneCode,
          values: _toneCodes,
          labelOf: (code) => _toneLabel(s, code),
          onChanged: (code) => _updatePersonaField({'tone_code': code}),
        ),
        const SizedBox(height: 12),
        _buildPersonaDropdown(
          label: s.personaPersonality,
          value: persona.personalityCode,
          values: _personalityCodes,
          labelOf: (code) => _personalityLabel(s, code),
          onChanged: (code) => _updatePersonaField({'personality_code': code}),
        ),
        const SizedBox(height: 12),
        _buildPersonaDropdown(
          label: s.personaDepth,
          value: persona.depthCode,
          values: _depthCodes,
          labelOf: (code) => _depthLabel(s, code),
          onChanged: (code) => _updatePersonaField({'depth_code': code}),
        ),
      ],
    );
  }

  Widget _buildPersonaDropdown({
    required String label,
    required String value,
    required List<String> values,
    required String Function(String code) labelOf,
    required Future<void> Function(String code) onChanged,
  }) {
    final safeValue = values.contains(value) ? value : values.first;
    return DropdownButtonFormField<String>(
      initialValue: safeValue,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: [
        for (final code in values)
          DropdownMenuItem(
            value: code,
            child: Text(labelOf(code)),
          ),
      ],
      onChanged: _savingPersona
          ? null
          : (code) {
              if (code != null && code != value) {
                onChanged(code);
              }
            },
    );
  }

  Widget _buildMemorySetting(S s, UserProfile profile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            s.memorySetting,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          subtitle: Text(
            s.memorySettingDesc,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          value: profile.memoryEnabled ?? true,
          onChanged: _savingMemory ? null : (v) => _setMemoryEnabled(v),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 4),
          child: Text(
            s.memorySettingPolicy,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Future<bool?> _confirmEnableMemory(S s) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.memoryConsentTitle),
        content: Text(s.memoryConsentMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(s.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(s.enableMemory),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(UserProfile profile) {
    return Center(
      child: CircleAvatar(
        radius: 50,
        backgroundImage: profile.profileImageUrl != null
            ? NetworkImage(profile.profileImageUrl!)
            : null,
        child: profile.profileImageUrl == null
            ? const Icon(Icons.person, size: 50)
            : null,
      ),
    );
  }

  Widget _buildActionButtons(S s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton(
          onPressed: () {
            // TODO: Edit Profile Dialog
          },
          child: Text(s.editProfile),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () => _showLogoutDialog(s),
          child: Text(s.logout),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {
            // TODO: Delete Account Confirm
          },
          child: Text(s.deleteAccount, style: const TextStyle(color: Colors.red)),
        ),
      ],
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(value,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const Divider(),
        ],
      ),
    );
  }

  void _showLogoutDialog(S s) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.logout),
        content: Text(s.logoutConfirm),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: Text(s.cancel)),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(authProvider.notifier).logout();
            },
            child: Text(s.logout, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
