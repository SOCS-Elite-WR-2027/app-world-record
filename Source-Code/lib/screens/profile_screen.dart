import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';
import 'change_password_screen.dart';
import 'disputes_screen.dart';
import 'edit_profile_screen.dart';
import 'notifications_screen.dart';
import 'saved_routes_screen.dart';
import 'settings_screen.dart';
import 'vehicles_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.onLogout});

  final VoidCallback? onLogout;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _authService = AuthService();

  UserProfileData _profile = const UserProfileData(
    name: 'TollMate Driver',
    email: 'driver@tollmate.app',
    phone: '+91 98765 43210',
    vehicleNumber: 'MH 12 AB 1234',
    vehicleClass: 'Car / SUV',
    avatarColor: AppColors.skyAccent,
  );

  Future<void> _openEditProfile() async {
    final updated = await Navigator.of(context).push<UserProfileData>(
      MaterialPageRoute(builder: (_) => EditProfileScreen(profile: _profile)),
    );
    if (updated != null && mounted) {
      setState(() => _profile = updated);
    }
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log out?'),
        content: const Text('You will need to sign in again to access your TollMate account.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _authService.signOut();
    if (!mounted) return;
    widget.onLogout?.call();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          TollGradientCard(
            child: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: _profile.avatarColor,
                      child: Text(
                        _profile.initials,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: GestureDetector(
                        onTap: _openEditProfile,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.navy900, width: 1.5),
                          ),
                          child: const Icon(Icons.edit_rounded, size: 13, color: AppColors.navy900),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _profile.name,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _profile.email,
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
          TollSectionHeader(
            title: 'Personal information',
            actionLabel: 'Edit',
            onAction: _openEditProfile,
          ),
          const SizedBox(height: 12),
          TollCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const TollIconBadge(icon: Icons.phone_outlined, color: AppColors.skyAccent, size: 40, iconSize: 20),
                  title: Text('Phone', style: textTheme.bodySmall),
                  subtitle: Text(_profile.phone, style: textTheme.titleSmall),
                ),
                const Divider(),
                ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const VehiclesScreen()),
                    );
                  },
                  leading: const TollIconBadge(icon: Icons.directions_car_rounded, color: AppColors.tealAccent, size: 40, iconSize: 20),
                  title: Text('Primary vehicle', style: textTheme.bodySmall),
                  subtitle: Text('${_profile.vehicleClass} · ${_profile.vehicleNumber}', style: textTheme.titleSmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Account & security'),
          const SizedBox(height: 12),
          TollCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  onTap: _openEditProfile,
                  leading: const TollIconBadge(icon: Icons.manage_accounts_outlined, color: AppColors.navy500, size: 40, iconSize: 20),
                  title: Text('Edit profile', style: textTheme.titleSmall),
                  subtitle: Text('Update name, photo accent & vehicle', style: textTheme.bodySmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
                const Divider(),
                ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SavedRoutesScreen()),
                    );
                  },
                  leading: const TollIconBadge(icon: Icons.bookmark_outline_rounded, color: AppColors.navy500, size: 40, iconSize: 20),
                  title: Text('Saved routes', style: textTheme.titleSmall),
                  subtitle: Text('Route history & toll comparison', style: textTheme.bodySmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
                const Divider(),
                ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const DisputesScreen()),
                    );
                  },
                  leading: const TollIconBadge(icon: Icons.gavel_rounded, color: AppColors.tealAccent, size: 40, iconSize: 20),
                  title: Text('Disputes & claims', style: textTheme.titleSmall),
                  subtitle: Text('Raise & track toll disputes', style: textTheme.bodySmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
                const Divider(),
                ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                    );
                  },
                  leading: const TollIconBadge(icon: Icons.notifications_outlined, color: AppColors.skyAccent, size: 40, iconSize: 20),
                  title: Text('Notifications & alerts', style: textTheme.titleSmall),
                  subtitle: Text('Low & critical FASTag balance alerts', style: textTheme.bodySmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
                const Divider(),
                ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),
                    );
                  },
                  leading: const TollIconBadge(icon: Icons.lock_outline_rounded, color: AppColors.amberAccent, size: 40, iconSize: 20),
                  title: Text('Password management', style: textTheme.titleSmall),
                  subtitle: Text('Change your account password', style: textTheme.bodySmall),
                  trailing: Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                ),
                const Divider(),
                ListTile(
                  onTap: _confirmLogout,
                  leading: const TollIconBadge(icon: Icons.logout_rounded, color: AppColors.error, size: 40, iconSize: 20),
                  title: Text('Log out', style: textTheme.titleSmall?.copyWith(color: AppColors.error)),
                  subtitle: Text('Sign out of this device', style: textTheme.bodySmall),
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.error),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
