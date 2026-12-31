import 'package:material_ui/material_ui.dart';

import 'toll_card.dart';
import 'toll_icon_badge.dart';

/// Compact KPI / metric card with icon badge, label, and bold value.
class TollStatTile extends StatelessWidget {
  const TollStatTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.accentColor,
    this.subtitle,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color? accentColor;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TollCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TollIconBadge(
            icon: icon,
            color: accentColor ?? scheme.primary,
            size: 40,
            iconSize: 20,
            radius: 12,
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(label, style: textTheme.bodySmall),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: textTheme.labelSmall?.copyWith(color: accentColor ?? scheme.primary),
            ),
          ],
        ],
      ),
    );
  }
}
