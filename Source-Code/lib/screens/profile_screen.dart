import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          TollGradientCard(
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person_rounded, color: AppColors.white, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TollMate Driver',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'FASTag linked · Offline ready',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.78),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Vehicles & FASTag'),
          const SizedBox(height: 12),
          TollCard(
            child: Row(
              children: [
                const TollIconBadge(
                  icon: Icons.directions_car_rounded,
                  color: AppColors.skyAccent,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Primary Vehicle', style: textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text('Car / SUV · MH 12 AB 1234', style: textTheme.bodySmall),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Preferences'),
          const SizedBox(height: 12),
          TollCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const TollIconBadge(
                    icon: Icons.notifications_outlined,
                    color: AppColors.amberAccent,
                    size: 40,
                    iconSize: 20,
                  ),
                  title: Text('Toll alerts', style: textTheme.titleSmall),
                  subtitle: Text('Notify before upcoming plazas', style: textTheme.bodySmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
                const Divider(),
                ListTile(
                  leading: const TollIconBadge(
                    icon: Icons.dark_mode_outlined,
                    color: AppColors.navy500,
                    size: 40,
                    iconSize: 20,
                  ),
                  title: Text('Appearance', style: textTheme.titleSmall),
                  subtitle: Text('Follows system light / dark theme', style: textTheme.bodySmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
                const Divider(),
                ListTile(
                  leading: const TollIconBadge(
                    icon: Icons.info_outline_rounded,
                    color: AppColors.tealAccent,
                    size: 40,
                    iconSize: 20,
                  ),
                  title: Text('About TollMate', style: textTheme.titleSmall),
                  subtitle: Text('Version 1.0.0', style: textTheme.bodySmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
