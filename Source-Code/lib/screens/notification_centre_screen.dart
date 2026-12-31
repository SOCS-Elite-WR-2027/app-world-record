import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

enum NotificationCategory { balance, duplicate, suspicious, trip, dispute }

class CentreNotification {
  const CentreNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.timeAgo,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final NotificationCategory category;
  final String timeAgo;
  final bool isRead;

  CentreNotification copyWith({bool? isRead}) {
    return CentreNotification(
      id: id,
      title: title,
      body: body,
      category: category,
      timeAgo: timeAgo,
      isRead: isRead ?? this.isRead,
    );
  }
}

class NotificationCentreScreen extends StatefulWidget {
  const NotificationCentreScreen({super.key});

  @override
  State<NotificationCentreScreen> createState() => _NotificationCentreScreenState();
}

class _NotificationCentreScreenState extends State<NotificationCentreScreen> {
  String _filter = 'All';

  final List<CentreNotification> _items = [
    const CentreNotification(
      id: 'n1',
      title: 'Low FASTag balance',
      body: 'Your HDFC Bank FASTag balance (₹320) is below your ₹500 threshold.',
      category: NotificationCategory.balance,
      timeAgo: '10m ago',
    ),
    const CentreNotification(
      id: 'n2',
      title: 'Duplicate deduction detected',
      body: 'Two identical ₹240 charges found at Khalapur Toll Plaza. Tap to review.',
      category: NotificationCategory.duplicate,
      timeAgo: '2h ago',
    ),
    const CentreNotification(
      id: 'n3',
      title: 'Suspicious transaction alert',
      body: 'Unusual late-night toll deduction at Jewar Toll Plaza needs verification.',
      category: NotificationCategory.suspicious,
      timeAgo: '5h ago',
    ),
    const CentreNotification(
      id: 'n4',
      title: 'Trip reminder: Mumbai → Pune',
      body: 'Scheduled journey has 2 toll plazas with an estimated toll of ₹320.',
      category: NotificationCategory.trip,
      timeAgo: '1d ago',
      isRead: true,
    ),
    const CentreNotification(
      id: 'n5',
      title: 'Dispute DSP-40218 updated',
      body: 'Your claim for Khalapur Toll Plaza moved to Under Review.',
      category: NotificationCategory.dispute,
      timeAgo: '2d ago',
      isRead: true,
    ),
  ];

  static const _filters = ['All', 'Unread', 'Balance', 'Security', 'Trips', 'Disputes'];

  void _markAllRead() {
    setState(() {
      for (var i = 0; i < _items.length; i++) {
        _items[i] = _items[i].copyWith(isRead: true);
      }
    });
  }

  void _markRead(String id) {
    setState(() {
      final idx = _items.indexWhere((n) => n.id == id);
      if (idx != -1) _items[idx] = _items[idx].copyWith(isRead: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final unreadCount = _items.where((n) => !n.isRead).length;

    final filtered = _items.where((n) {
      if (_filter == 'Unread') return !n.isRead;
      if (_filter == 'Balance') return n.category == NotificationCategory.balance;
      if (_filter == 'Security') {
        return n.category == NotificationCategory.duplicate ||
            n.category == NotificationCategory.suspicious;
      }
      if (_filter == 'Trips') return n.category == NotificationCategory.trip;
      if (_filter == 'Disputes') return n.category == NotificationCategory.dispute;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification centre'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: _filters.map((f) {
              return ChoiceChip(
                label: Text(f),
                selected: _filter == f,
                onSelected: (_) => setState(() => _filter = f),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          TollSectionHeader(title: '$unreadCount unread'),
          const SizedBox(height: 12),
          for (final item in filtered) ...[
            _NotificationCard(
              item: item,
              textTheme: textTheme,
              onTap: () => _markRead(item.id),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.textTheme,
    required this.onTap,
  });

  final CentreNotification item;
  final TextTheme textTheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (item.category) {
      NotificationCategory.balance => (Icons.account_balance_wallet_outlined, AppColors.warning),
      NotificationCategory.duplicate => (Icons.content_copy_rounded, AppColors.error),
      NotificationCategory.suspicious => (Icons.shield_outlined, AppColors.error),
      NotificationCategory.trip => (Icons.route_rounded, AppColors.skyAccent),
      NotificationCategory.dispute => (Icons.gavel_rounded, AppColors.tealAccent),
    };

    return TollCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TollIconBadge(icon: icon, color: color),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: item.isRead ? FontWeight.w600 : FontWeight.w800,
                        ),
                      ),
                    ),
                    if (!item.isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.skyAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(item.body, style: textTheme.bodySmall),
                const SizedBox(height: 6),
                Text(item.timeAgo, style: textTheme.labelSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
