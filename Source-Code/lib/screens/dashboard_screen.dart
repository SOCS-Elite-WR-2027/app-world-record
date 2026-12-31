import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';
import '../widgets/toll_stat_tile.dart';
import 'wallet_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onCalculate});

  final VoidCallback onCalculate;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Row(
            children: [
              const TollIconBadge(
                icon: Icons.toll_rounded,
                color: AppColors.white,
                backgroundColor: AppColors.navy800,
                size: 46,
                iconSize: 24,
                radius: 14,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('TollMate', style: textTheme.headlineMedium),
                    Text('Smart highway toll estimator', style: textTheme.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          TollGradientCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'PLANNING A TRIP?',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Estimate your highway toll costs before you drive',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onCalculate,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.navy900,
                  ),
                  icon: const Icon(Icons.route_rounded),
                  label: const Text('Start estimate'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Quick overview'),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(
                child: TollStatTile(
                  label: 'Saved trips',
                  value: '0',
                  icon: Icons.bookmark_outline_rounded,
                  accentColor: AppColors.skyAccent,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: TollStatTile(
                  label: 'Total tolls',
                  value: '₹0',
                  icon: Icons.account_balance_wallet_outlined,
                  accentColor: AppColors.tealAccent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Highlights'),
          const SizedBox(height: 12),
          TollCard(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const WalletScreen()),
              );
            },
            child: Row(
              children: [
                const TollIconBadge(
                  icon: Icons.account_balance_wallet_rounded,
                  color: AppColors.tealAccent,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('FASTag Wallet', style: textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text('Balance, issuer & low-balance alerts', style: textTheme.bodySmall),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TollCard(
            onTap: onCalculate,
            child: Row(
              children: [
                const TollIconBadge(
                  icon: Icons.local_shipping_outlined,
                  color: AppColors.amberAccent,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Vehicle classes', style: textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text('Car, SUV, LCV, Bus & Truck toll rates', style: textTheme.bodySmall),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
