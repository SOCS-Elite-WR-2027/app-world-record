import 'package:material_ui/material_ui.dart';

/// Rounded tinted icon container used across TollMate cards and list rows.
class TollIconBadge extends StatelessWidget {
  const TollIconBadge({
    super.key,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.size = 44,
    this.iconSize = 22,
    this.radius = 14,
  });

  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final double size;
  final double iconSize;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fg = color ?? scheme.primary;
    final bg = backgroundColor ?? fg.withValues(alpha: 0.12);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(icon, color: fg, size: iconSize),
    );
  }
}
