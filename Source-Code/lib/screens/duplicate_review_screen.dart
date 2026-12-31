import 'package:material_ui/material_ui.dart';

import '../services/duplicate_detector_service.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class DuplicateReviewScreen extends StatefulWidget {
  const DuplicateReviewScreen({super.key, required this.flags});

  final List<DuplicateFlag> flags;

  @override
  State<DuplicateReviewScreen> createState() => _DuplicateReviewScreenState();
}

class _DuplicateReviewScreenState extends State<DuplicateReviewScreen> {
  late final List<DuplicateFlag> _flags;

  @override
  void initState() {
    super.initState();
    _flags = List.of(widget.flags);
  }

  void _updateStatus(int index, DuplicateReviewStatus status) {
    setState(() => _flags[index] = _flags[index].copyWith(status: status));
    final label = status == DuplicateReviewStatus.disputed
        ? 'Dispute flagged for bank review'
        : 'Marked as valid transaction';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(label)));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final pendingCount =
        _flags.where((f) => f.status == DuplicateReviewStatus.pending).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Duplicate detection')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          TollGradientCard(
            child: Row(
              children: [
                const TollIconBadge(
                  icon: Icons.content_copy_rounded,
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
                        pendingCount == 0
                            ? 'All reviewed'
                            : '$pendingCount pending review',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_flags.length} possible duplicate deduction(s) detected',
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
          const TollSectionHeader(title: 'Flagged deductions'),
          const SizedBox(height: 12),
          for (var i = 0; i < _flags.length; i++) ...[
            _FlagCard(
              flag: _flags[i],
              textTheme: textTheme,
              onDismiss: () => _updateStatus(i, DuplicateReviewStatus.dismissed),
              onDispute: () => _updateStatus(i, DuplicateReviewStatus.disputed),
            ),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _FlagCard extends StatelessWidget {
  const _FlagCard({
    required this.flag,
    required this.textTheme,
    required this.onDismiss,
    required this.onDispute,
  });

  final DuplicateFlag flag;
  final TextTheme textTheme;
  final VoidCallback onDismiss;
  final VoidCallback onDispute;

  @override
  Widget build(BuildContext context) {
    final badgeColor = switch (flag.status) {
      DuplicateReviewStatus.pending => AppColors.warning,
      DuplicateReviewStatus.dismissed => AppColors.success,
      DuplicateReviewStatus.disputed => AppColors.error,
    };
    final badgeLabel = switch (flag.status) {
      DuplicateReviewStatus.pending => 'PENDING',
      DuplicateReviewStatus.dismissed => 'VALID',
      DuplicateReviewStatus.disputed => 'DISPUTED',
    };

    return TollCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(flag.primary.plaza, style: textTheme.titleMedium),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  badgeLabel,
                  style: TextStyle(
                    color: badgeColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(flag.reason, style: textTheme.bodySmall),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 8),
          Text(
            '${flag.primary.id} · ${flag.primary.date} ${flag.primary.time} · ${flag.primary.formattedAmount}',
            style: textTheme.labelMedium,
          ),
          const SizedBox(height: 4),
          Text(
            '${flag.duplicate.id} · ${flag.duplicate.date} ${flag.duplicate.time} · ${flag.duplicate.formattedAmount}',
            style: textTheme.labelMedium,
          ),
          if (flag.status == DuplicateReviewStatus.pending) ...[
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: onDismiss,
                  child: const Text('Mark valid'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: onDispute,
                  icon: const Icon(Icons.flag_outlined, size: 18),
                  label: const Text('Flag dispute'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: AppColors.white,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
