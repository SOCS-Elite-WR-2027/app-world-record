import 'package:material_ui/material_ui.dart';

import '../models/toll_transaction.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';
import '../widgets/toll_stat_tile.dart';
import 'notification_centre_screen.dart';
import 'transaction_detail_screen.dart';
import 'vehicles_screen.dart';
import 'wallet_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onCalculate});

  final VoidCallback onCalculate;

  static const _monthlySpend = [
    ('Aug', 0.44, '₹540'),
    ('Sep', 0.62, '₹760'),
    ('Oct', 0.36, '₹420'),
    ('Nov', 0.78, '₹980'),
    ('Dec', 0.70, '₹905'),
  ];

  static const _recentTransactions = [
    TollTransaction(
      id: 'TXN-2026-9081',
      plaza: 'Khalapur Toll Plaza',
      location: 'Mumbai–Pune Expressway, MH',
      amount: 240,
      date: '29 Dec 2026',
      time: '09:42 AM',
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      isCredit: false,
      status: 'Paid via FASTag',
      fastagId: '34161FA820329A01',
      paymentMode: 'FASTag Wallet',
    ),
    TollTransaction(
      id: 'TXN-2026-9040',
      plaza: 'FASTag Wallet Recharge',
      location: 'Online · HDFC Bank',
      amount: 1000,
      date: '27 Dec 2026',
      time: '06:18 PM',
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      isCredit: true,
      status: 'Success',
      fastagId: '34161FA820329A01',
      paymentMode: 'UPI',
    ),
  ];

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
                    Text('Smart highway toll companion', style: textTheme.bodyMedium),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const NotificationCentreScreen()),
                  );
                },
                icon: const Icon(Icons.notifications_outlined),
                tooltip: 'Notification centre',
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const WalletScreen()),
                  );
                },
                icon: const Icon(Icons.account_balance_wallet_outlined),
                tooltip: 'FASTag Wallet',
              ),
            ],
          ),
          const SizedBox(height: 20),
          TollGradientCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'FASTAG WALLET BALANCE',
                      style: TextStyle(
                        color: AppColors.white.withValues(alpha: 0.72),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.amberAccent.withValues(alpha: 0.24),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Text(
                        'LOW BALANCE',
                        style: TextStyle(
                          color: AppColors.amberAccent,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  '₹320',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'HDFC Bank · Linked to MH 12 AB 1234',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.78),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    FilledButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const WalletScreen()),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.navy900,
                      ),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('Add money'),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: onCalculate,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.white,
                        side: BorderSide(color: AppColors.white.withValues(alpha: 0.35)),
                      ),
                      icon: const Icon(Icons.route_rounded, size: 18),
                      label: const Text('Plan trip'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Expanded(
                child: TollStatTile(
                  label: 'Total spending',
                  value: '₹905',
                  icon: Icons.trending_up_rounded,
                  accentColor: AppColors.skyAccent,
                  subtitle: 'This month',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TollStatTile(
                  label: 'Primary vehicle',
                  value: 'Creta',
                  icon: Icons.directions_car_rounded,
                  accentColor: AppColors.tealAccent,
                  subtitle: 'MH 12 AB 1234',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const VehiclesScreen()),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Financial overview'),
          const SizedBox(height: 12),
          TollCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Monthly toll spend', style: textTheme.titleSmall),
                const SizedBox(height: 2),
                Text('Last 5 months', style: textTheme.bodySmall),
                const SizedBox(height: 18),
                SizedBox(
                  height: 140,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _monthlySpend.map((entry) {
                      final (month, ratio, amount) = entry;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(amount, style: textTheme.labelSmall),
                          const SizedBox(height: 6),
                          Container(
                            width: 30,
                            height: 86 * ratio,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [AppColors.skyAccent, AppColors.navy700],
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(month, style: textTheme.labelMedium),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          TollSectionHeader(
            title: 'Active trips',
            actionLabel: 'View all',
            onAction: onCalculate,
          ),
          const SizedBox(height: 12),
          TollCard(
            onTap: onCalculate,
            child: Row(
              children: [
                const TollIconBadge(
                  icon: Icons.navigation_rounded,
                  color: AppColors.tealAccent,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Mumbai → Pune', style: textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text('148 km · 2 toll plazas · Est. ₹320', style: textTheme.bodySmall),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Recent transactions'),
          const SizedBox(height: 12),
          for (final tx in _recentTransactions) ...[
            TollCard(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => TransactionDetailScreen(transaction: tx),
                  ),
                );
              },
              child: Row(
                children: [
                  TollIconBadge(
                    icon: tx.isCredit
                        ? Icons.add_circle_outline_rounded
                        : Icons.toll_rounded,
                    color: tx.isCredit ? AppColors.success : AppColors.navy600,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tx.plaza, style: textTheme.titleMedium),
                        const SizedBox(height: 2),
                        Text('${tx.date} · ${tx.time}', style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                  Text(
                    tx.formattedAmount,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: tx.isCredit ? AppColors.success : null,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
