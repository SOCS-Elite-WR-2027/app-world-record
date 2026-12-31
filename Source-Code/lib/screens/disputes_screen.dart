import 'package:material_ui/material_ui.dart';

import '../models/dispute.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';
import 'create_dispute_screen.dart';

class DisputesScreen extends StatefulWidget {
  const DisputesScreen({super.key});

  @override
  State<DisputesScreen> createState() => _DisputesScreenState();
}

class _DisputesScreenState extends State<DisputesScreen> {
  String _filter = 'All';

  final List<Dispute> _disputes = [
    const Dispute(
      id: 'DSP-40218',
      transactionId: 'TXN-2026-9081',
      plaza: 'Khalapur Toll Plaza',
      amount: 240,
      vehicleReg: 'MH 12 AB 1234',
      reason: 'Duplicate deduction',
      notes: 'Charged twice within 2 minutes while crossing lane 4.',
      attachments: ['Toll receipt photo', 'Bank SMS screenshot'],
      createdAt: '29 Dec 2026',
      status: DisputeStatus.underReview,
    ),
    const Dispute(
      id: 'DSP-39804',
      transactionId: 'TXN-2026-9012',
      plaza: 'Jewar Toll Plaza',
      amount: 185,
      vehicleReg: 'DL 04 CD 5678',
      reason: 'Wrong amount charged',
      notes: 'LCV rate deducted higher than standard single journey tariff.',
      attachments: ['GPS trip log'],
      createdAt: '24 Dec 2026',
      status: DisputeStatus.resolved,
    ),
  ];

  static const _filters = ['All', 'Submitted', 'Under Review', 'Resolved', 'Rejected'];

  Future<void> _createDispute() async {
    final created = await Navigator.of(context).push<Dispute>(
      MaterialPageRoute(builder: (_) => const CreateDisputeScreen()),
    );
    if (created == null || !mounted) return;
    setState(() => _disputes.insert(0, created));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Dispute ${created.id} submitted')),
    );
  }

  void _showStatusTracker(Dispute d) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        final textTheme = Theme.of(context).textTheme;
        final stepIndex = switch (d.status) {
          DisputeStatus.submitted => 0,
          DisputeStatus.underReview => 1,
          DisputeStatus.resolved => 2,
          DisputeStatus.rejected => 2,
        };
        final steps = [
          ('Submitted', 'Claim received for ${d.transactionId}'),
          ('Under review', 'Issuer bank is verifying toll plaza logs'),
          (
            d.status == DisputeStatus.rejected ? 'Rejected' : 'Resolved',
            d.status == DisputeStatus.rejected
                ? 'Claim closed — contact issuer for appeal'
                : 'Refund processed to FASTag wallet',
          ),
        ];

        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${d.id} · ${d.plaza}', style: textTheme.titleLarge),
              const SizedBox(height: 4),
              Text('${d.reason} · ${d.formattedAmount}', style: textTheme.bodySmall),
              const SizedBox(height: 18),
              for (var i = 0; i < steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        i <= stepIndex ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                        color: i <= stepIndex ? AppColors.tealAccent : AppColors.lightBorder,
                        size: 22,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(steps[i].$1, style: textTheme.titleSmall),
                            Text(steps[i].$2, style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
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
    final openCount = _disputes
        .where((d) => d.status == DisputeStatus.submitted || d.status == DisputeStatus.underReview)
        .length;
    final resolvedCount =
        _disputes.where((d) => d.status == DisputeStatus.resolved).length;

    final filtered = _disputes.where((d) {
      if (_filter == 'Submitted') return d.status == DisputeStatus.submitted;
      if (_filter == 'Under Review') return d.status == DisputeStatus.underReview;
      if (_filter == 'Resolved') return d.status == DisputeStatus.resolved;
      if (_filter == 'Rejected') return d.status == DisputeStatus.rejected;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Disputes & claims')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createDispute,
        backgroundColor: AppColors.navy800,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Raise dispute'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
        children: [
          TollGradientCard(
            child: Row(
              children: [
                const TollIconBadge(
                  icon: Icons.gavel_rounded,
                  color: AppColors.white,
                  backgroundColor: Color(0x2EFFFFFF),
                  size: 52,
                  iconSize: 26,
                  radius: 16,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$openCount Open · $resolvedCount Resolved',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Track claims & evidence in one place',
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
          const SizedBox(height: 18),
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
          TollSectionHeader(title: '${filtered.length} disputes'),
          const SizedBox(height: 12),
          for (final d in filtered) ...[
            TollCard(
              onTap: () => _showStatusTracker(d),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(d.plaza, style: textTheme.titleMedium)),
                      _StatusChip(status: d.status),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('${d.id} · ${d.reason} · ${d.formattedAmount}', style: textTheme.bodySmall),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.attach_file_rounded, size: 14, color: AppColors.navy500),
                      const SizedBox(width: 4),
                      Text('${d.attachments.length} attachment(s)', style: textTheme.labelSmall),
                      const Spacer(),
                      Text('Created ${d.createdAt}', style: textTheme.labelSmall),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final DisputeStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, label) = switch (status) {
      DisputeStatus.submitted => (AppColors.skyAccent, 'SUBMITTED'),
      DisputeStatus.underReview => (AppColors.warning, 'UNDER REVIEW'),
      DisputeStatus.resolved => (AppColors.success, 'RESOLVED'),
      DisputeStatus.rejected => (AppColors.error, 'REJECTED'),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w800),
      ),
    );
  }
}
