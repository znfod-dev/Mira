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
  UserProfile? _profile;
  bool _loading = true;
  Object? _error;
  bool _savingMemory = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final profile = await ref.read(authRepositoryProvider).getProfile();
      if (!mounted) return;
      setState(() {
        _profile = profile;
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
    ref.read(localeProvider.notifier).setLanguage(lang);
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

  Widget _buildMemorySetting(S s, UserProfile profile) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(s.memorySetting,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      subtitle: Text(s.memorySettingDesc,
          style: const TextStyle(fontSize: 12, color: Colors.grey)),
      value: profile.memoryEnabled ?? true,
      onChanged: _savingMemory ? null : (v) => _setMemoryEnabled(v),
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
