import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';
import 'change_password_screen.dart';
import 'help_centre_screen.dart';
import 'notifications_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _themeMode = 'System';
  String _language = 'English';
  String _currency = 'INR (₹)';
  bool _maskSensitiveData = true;
  bool _offlineOnly = true;

  static const _themes = ['System', 'Light', 'Dark'];
  static const _languages = ['English', 'Hindi', 'Marathi', 'Tamil', 'Telugu'];
  static const _currencies = ['INR (₹)', 'USD (\$)', 'EUR (€)'];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _themeMode = prefs.getString('set_theme') ?? 'System';
      _language = prefs.getString('set_language') ?? 'English';
      _currency = prefs.getString('set_currency') ?? 'INR (₹)';
      _maskSensitiveData = prefs.getBool('set_mask_sensitive') ?? true;
      _offlineOnly = prefs.getBool('set_offline_only') ?? true;
    });
  }

  Future<void> _saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<void> _saveBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  Future<void> _confirmClearData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear local data?'),
        content: const Text('This resets saved preferences on this device. Your cloud data is unaffected.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Local preferences cleared')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          const TollSectionHeader(title: 'Appearance & region'),
          const SizedBox(height: 12),
          TollCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: _themeMode,
                  decoration: const InputDecoration(
                    labelText: 'Theme',
                    prefixIcon: Icon(Icons.dark_mode_outlined),
                  ),
                  items: _themes.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() => _themeMode = v);
                    _saveString('set_theme', v);
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _language,
                  decoration: const InputDecoration(
                    labelText: 'Language',
                    prefixIcon: Icon(Icons.language_rounded),
                  ),
                  items: _languages.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() => _language = v);
                    _saveString('set_language', v);
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: _currency,
                  decoration: const InputDecoration(
                    labelText: 'Currency',
                    prefixIcon: Icon(Icons.currency_rupee_rounded),
                  ),
                  items: _currencies.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() => _currency = v);
                    _saveString('set_currency', v);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Notifications'),
          const SizedBox(height: 12),
          TollCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                );
              },
              leading: const TollIconBadge(icon: Icons.notifications_outlined, color: AppColors.skyAccent, size: 40, iconSize: 20),
              title: Text('Notification preferences', style: textTheme.titleSmall),
              subtitle: Text('Low/critical balance & trip alerts', style: textTheme.bodySmall),
              trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Privacy'),
          const SizedBox(height: 12),
          TollCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Mask sensitive IDs', style: textTheme.titleSmall),
                  subtitle: Text('Hide FASTag ID, phone & email in views', style: textTheme.bodySmall),
                  value: _maskSensitiveData,
                  onChanged: (v) {
                    setState(() => _maskSensitiveData = v);
                    _saveBool('set_mask_sensitive', v);
                  },
                ),
                const Divider(),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Offline-only analytics', style: textTheme.titleSmall),
                  subtitle: Text('Keep spending summaries on this device', style: textTheme.bodySmall),
                  value: _offlineOnly,
                  onChanged: (v) {
                    setState(() => _offlineOnly = v);
                    _saveBool('set_offline_only', v);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Support'),
          const SizedBox(height: 12),
          TollCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const HelpCentreScreen()),
                );
              },
              leading: const TollIconBadge(icon: Icons.help_outline_rounded, color: AppColors.tealAccent, size: 40, iconSize: 20),
              title: Text('Help centre', style: textTheme.titleSmall),
              subtitle: Text('FAQs, guides, troubleshooting & support', style: textTheme.bodySmall),
              trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Account management'),
          const SizedBox(height: 12),
          TollCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),
                    );
                  },
                  leading: const TollIconBadge(icon: Icons.lock_outline_rounded, color: AppColors.amberAccent, size: 40, iconSize: 20),
                  title: Text('Change password', style: textTheme.titleSmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
                const Divider(),
                ListTile(
                  onTap: _confirmClearData,
                  leading: const TollIconBadge(icon: Icons.delete_sweep_outlined, color: AppColors.error, size: 40, iconSize: 20),
                  title: Text('Clear local data', style: textTheme.titleSmall?.copyWith(color: AppColors.error)),
                  subtitle: Text('Reset saved app preferences', style: textTheme.bodySmall),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
