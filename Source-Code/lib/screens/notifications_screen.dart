import 'package:material_ui/material_ui.dart';

import '../services/notification_service.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _service = NotificationService();
  NotificationPreferences _prefs = const NotificationPreferences();
  final List<LocalNotificationItem> _history = [];

  static const double _sampleBalance = 320;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final loaded = await _service.loadPreferences();
    if (!mounted) return;
    setState(() => _prefs = loaded);
  }

  Future<void> _update(NotificationPreferences updated) async {
    setState(() => _prefs = updated);
    await _service.savePreferences(updated);
  }

  void _sendTestNotification() {
    final alert = _service.buildBalanceAlert(_sampleBalance, _prefs);
    setState(() => _history.insert(0, alert));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${alert.title}: ${alert.body}'),
        backgroundColor: alert.severity == AlertSeverity.critical
            ? AppColors.error
            : (alert.severity == AlertSeverity.low ? AppColors.warning : AppColors.tealAccent),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications & alerts')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          const TollSectionHeader(title: 'Balance alerts'),
          const SizedBox(height: 12),
          TollCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Low balance warning', style: textTheme.titleMedium),
                  subtitle: Text(
                    'Warn when below ₹${_prefs.lowBalanceThreshold.toStringAsFixed(0)}',
                    style: textTheme.bodySmall,
                  ),
                  value: _prefs.lowBalanceEnabled,
                  onChanged: (v) => _update(_prefs.copyWith(lowBalanceEnabled: v)),
                ),
                if (_prefs.lowBalanceEnabled)
                  Slider(
                    value: _prefs.lowBalanceThreshold,
                    min: 100,
                    max: 2000,
                    divisions: 19,
                    label: '₹${_prefs.lowBalanceThreshold.toStringAsFixed(0)}',
                    onChanged: (v) => _update(_prefs.copyWith(lowBalanceThreshold: v)),
                  ),
                const Divider(),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Critical balance alert', style: textTheme.titleMedium),
                  subtitle: Text(
                    'Urgent alert at or below ₹${_prefs.criticalBalanceThreshold.toStringAsFixed(0)}',
                    style: textTheme.bodySmall,
                  ),
                  value: _prefs.criticalBalanceEnabled,
                  onChanged: (v) => _update(_prefs.copyWith(criticalBalanceEnabled: v)),
                ),
                if (_prefs.criticalBalanceEnabled)
                  Slider(
                    value: _prefs.criticalBalanceThreshold,
                    min: 50,
                    max: 1000,
                    divisions: 19,
                    activeColor: AppColors.error,
                    label: '₹${_prefs.criticalBalanceThreshold.toStringAsFixed(0)}',
                    onChanged: (v) => _update(_prefs.copyWith(criticalBalanceThreshold: v)),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Preferences'),
          const SizedBox(height: 12),
          TollCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Trip toll alerts', style: textTheme.titleSmall),
                  subtitle: Text('Notify before upcoming toll plazas', style: textTheme.bodySmall),
                  value: _prefs.tripAlertsEnabled,
                  onChanged: (v) => _update(_prefs.copyWith(tripAlertsEnabled: v)),
                ),
                const Divider(),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Recharge confirmations', style: textTheme.titleSmall),
                  subtitle: Text('Confirm when wallet top-up succeeds', style: textTheme.bodySmall),
                  value: _prefs.rechargeAlertsEnabled,
                  onChanged: (v) => _update(_prefs.copyWith(rechargeAlertsEnabled: v)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _sendTestNotification,
            icon: const Icon(Icons.notifications_active_outlined),
            label: const Text('Send test local notification'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.navy800,
              foregroundColor: AppColors.white,
            ),
          ),
          if (_history.isNotEmpty) ...[
            const SizedBox(height: 24),
            const TollSectionHeader(title: 'Recent local alerts'),
            const SizedBox(height: 12),
            for (final item in _history) ...[
              TollCard(
                child: Row(
                  children: [
                    TollIconBadge(
                      icon: item.severity == AlertSeverity.critical
                          ? Icons.error_outline_rounded
                          : (item.severity == AlertSeverity.low
                              ? Icons.warning_amber_rounded
                              : Icons.check_circle_outline_rounded),
                      color: item.severity == AlertSeverity.critical
                          ? AppColors.error
                          : (item.severity == AlertSeverity.low
                              ? AppColors.warning
                              : AppColors.tealAccent),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title, style: textTheme.titleSmall),
                          const SizedBox(height: 2),
                          Text(item.body, style: textTheme.bodySmall),
                        ],
                      ),
                    ),
                    Text(item.timestamp, style: textTheme.labelSmall),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],
          ],
        ],
      ),
    );
  }
}
