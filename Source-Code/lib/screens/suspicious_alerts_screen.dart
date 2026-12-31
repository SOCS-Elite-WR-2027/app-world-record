import 'package:material_ui/material_ui.dart';

import '../services/suspicious_detector_service.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class SuspiciousAlertsScreen extends StatefulWidget {
  const SuspiciousAlertsScreen({super.key, required this.assessments});

  final List<SuspiciousAssessment> assessments;

  @override
  State<SuspiciousAlertsScreen> createState() => _SuspiciousAlertsScreenState();
}

class _SuspiciousAlertsScreenState extends State<SuspiciousAlertsScreen> {
  late final List<SuspiciousAssessment> _items;
  String _filter = 'All';

  static const _filters = ['All', 'Normal', 'Needs Review', 'Disputed'];

  @override
  void initState() {
    super.initState();
    _items = List.of(widget.assessments);
  }

  void _setStatus(int index, VerificationStatus status) {
    setState(() => _items[index] = _items[index].copyWith(status: status));
    final message = switch (status) {
      VerificationStatus.normal => 'Transaction verified as normal',
      VerificationStatus.needsReview => 'Marked as needs review',
      VerificationStatus.disputed => 'Transaction escalated as disputed',
    };
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filteredEntries = _items.asMap().entries.where((entry) {
      final s = entry.value.status;
      if (_filter == 'Normal') return s == VerificationStatus.normal;
      if (_filter == 'Needs Review') return s == VerificationStatus.needsReview;
      if (_filter == 'Disputed') return s == VerificationStatus.disputed;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Transaction verification')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Wrap(
            spacing: 8,
            children: _filters.map((f) {
              return ChoiceChip(
                label: Text(f),
                selected: _filter == f,
                onSelected: (_) => setState(() => _filter = f),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          TollSectionHeader(title: '${filteredEntries.length} verified records'),
          const SizedBox(height: 12),
          for (final entry in filteredEntries) ...[
            _AssessmentCard(
              item: entry.value,
              textTheme: textTheme,
              onMarkNormal: () => _setStatus(entry.key, VerificationStatus.normal),
              onDispute: () => _setStatus(entry.key, VerificationStatus.disputed),
            ),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _AssessmentCard extends StatelessWidget {
  const _AssessmentCard({
    required this.item,
    required this.textTheme,
    required this.onMarkNormal,
    required this.onDispute,
  });

  final SuspiciousAssessment item;
  final TextTheme textTheme;
  final VoidCallback onMarkNormal;
  final VoidCallback onDispute;

  @override
  Widget build(BuildContext context) {
    final tx = item.transaction;
    final (color, label, icon) = switch (item.status) {
      VerificationStatus.normal => (AppColors.success, 'NORMAL', Icons.verified_rounded),
      VerificationStatus.needsReview => (AppColors.warning, 'NEEDS REVIEW', Icons.warning_amber_rounded),
      VerificationStatus.disputed => (AppColors.error, 'DISPUTED', Icons.gpp_bad_rounded),
    };

    return TollCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TollIconBadge(icon: icon, color: color),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tx.plaza, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text('${tx.date} · ${tx.time} · ${tx.vehicleReg}', style: textTheme.bodySmall),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    tx.formattedAmount,
                    style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (item.warnings.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: item.warnings
                    .map((w) => Text('• $w', style: textTheme.bodySmall?.copyWith(color: color)))
                    .toList(),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (item.status != VerificationStatus.normal)
                TextButton(
                  onPressed: onMarkNormal,
                  child: const Text('Mark normal'),
                ),
              if (item.status != VerificationStatus.disputed) ...[
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: onDispute,
                  icon: const Icon(Icons.flag_outlined, size: 18),
                  label: const Text('Dispute'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: AppColors.white,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
