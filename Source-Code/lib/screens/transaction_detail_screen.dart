import 'package:material_ui/material_ui.dart';

import '../models/toll_transaction.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({super.key, required this.transaction});

  final TollTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final tx = transaction;
    final accent = tx.isCredit ? AppColors.success : AppColors.skyAccent;

    return Scaffold(
      appBar: AppBar(title: const Text('Transaction details')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          TollGradientCard(
            child: Column(
              children: [
                TollIconBadge(
                  icon: tx.isCredit
                      ? Icons.add_circle_outline_rounded
                      : Icons.toll_rounded,
                  color: AppColors.white,
                  backgroundColor: accent.withValues(alpha: 0.28),
                  size: 56,
                  iconSize: 28,
                  radius: 18,
                ),
                const SizedBox(height: 14),
                Text(
                  tx.formattedAmount,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  tx.plaza,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    tx.status.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Receipt breakdown'),
          const SizedBox(height: 12),
          TollCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
            child: Column(
              children: [
                _DetailRow(label: 'Reference ID', value: tx.id, textTheme: textTheme),
                const Divider(),
                _DetailRow(label: 'Location', value: tx.location, textTheme: textTheme),
                const Divider(),
                _DetailRow(label: 'Date', value: tx.date, textTheme: textTheme),
                const Divider(),
                _DetailRow(label: 'Time', value: tx.time, textTheme: textTheme),
                const Divider(),
                _DetailRow(label: 'Vehicle', value: '${tx.vehicleReg} (${tx.vehicleClass})', textTheme: textTheme),
                const Divider(),
                _DetailRow(label: 'FASTag ID', value: tx.fastagId, textTheme: textTheme),
                const Divider(),
                _DetailRow(label: 'Payment mode', value: tx.paymentMode, textTheme: textTheme),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    required this.textTheme,
  });

  final String label;
  final String value;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: textTheme.bodyMedium),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: textTheme.titleSmall,
            ),
          ),
        ],
      ),
    );
  }
}
