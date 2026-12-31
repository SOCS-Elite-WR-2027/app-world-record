import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  double _balance = 320;
  double _minBalance = 500;

  static const _quickAmounts = [200.0, 500.0, 1000.0, 2000.0];

  bool get _isLowBalance => _balance < _minBalance;

  void _recharge(double amount) {
    setState(() => _balance += amount);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Recharged ₹${amount.toStringAsFixed(0)} successfully')),
    );
  }

  void _showRechargeSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        final textTheme = Theme.of(context).textTheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Recharge FASTag wallet', style: textTheme.titleLarge),
              const SizedBox(height: 6),
              Text('Choose an amount to add instantly', style: textTheme.bodySmall),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _quickAmounts.map((amt) {
                  return ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 18),
                    label: Text('₹${amt.toStringAsFixed(0)}'),
                    onPressed: () {
                      Navigator.of(context).pop();
                      _recharge(amt);
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('FASTag Wallet')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          if (_isLowBalance) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: AppColors.warning),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Low balance: below your ₹${_minBalance.toStringAsFixed(0)} threshold. Recharge to avoid double toll fees.',
                      style: textTheme.bodySmall?.copyWith(color: AppColors.warning, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          TollGradientCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'AVAILABLE BALANCE',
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
                        color: (_isLowBalance ? AppColors.amberAccent : AppColors.tealAccent)
                            .withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        _isLowBalance ? 'LOW BALANCE' : 'HEALTHY',
                        style: TextStyle(
                          color: _isLowBalance ? AppColors.amberAccent : AppColors.tealAccent,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '₹${_balance.toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Minimum threshold: ₹${_minBalance.toStringAsFixed(0)}',
                  style: TextStyle(color: AppColors.white.withValues(alpha: 0.75), fontSize: 13),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _showRechargeSheet,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.navy900,
                  ),
                  icon: const Icon(Icons.add_circle_outline_rounded),
                  label: const Text('Add money'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Issuer & linked vehicle'),
          const SizedBox(height: 12),
          TollCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const TollIconBadge(icon: Icons.account_balance_outlined, color: AppColors.skyAccent, size: 40, iconSize: 20),
                  title: Text('Issuer bank', style: textTheme.bodySmall),
                  subtitle: Text('HDFC Bank FASTag', style: textTheme.titleSmall),
                ),
                const Divider(),
                ListTile(
                  leading: const TollIconBadge(icon: Icons.nfc_rounded, color: AppColors.navy500, size: 40, iconSize: 20),
                  title: Text('FASTag ID', style: textTheme.bodySmall),
                  subtitle: Text('34161FA820329A01', style: textTheme.titleSmall),
                ),
                const Divider(),
                ListTile(
                  leading: const TollIconBadge(icon: Icons.directions_car_rounded, color: AppColors.tealAccent, size: 40, iconSize: 20),
                  title: Text('Linked vehicle', style: textTheme.bodySmall),
                  subtitle: Text('Hyundai Creta · MH 12 AB 1234', style: textTheme.titleSmall),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Minimum balance alert'),
          const SizedBox(height: 12),
          TollCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Alert threshold', style: textTheme.titleMedium),
                    Text(
                      '₹${_minBalance.toStringAsFixed(0)}',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.skyAccent,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Get notified whenever wallet balance falls below this amount.', style: textTheme.bodySmall),
                Slider(
                  value: _minBalance,
                  min: 100,
                  max: 2000,
                  divisions: 19,
                  label: '₹${_minBalance.toStringAsFixed(0)}',
                  onChanged: (value) => setState(() => _minBalance = value),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
