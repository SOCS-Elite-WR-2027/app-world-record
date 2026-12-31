import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_section_header.dart';
import '../widgets/toll_stat_tile.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  static const _monthlyData = [
    ('Aug', 0.42, '₹540'),
    ('Sep', 0.58, '₹760'),
    ('Oct', 0.35, '₹420'),
    ('Nov', 0.72, '₹980'),
    ('Dec', 0.66, '₹905'),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Row(
            children: const [
              Expanded(
                child: TollStatTile(
                  label: 'Avg. per trip',
                  value: '₹302',
                  icon: Icons.trending_up_rounded,
                  accentColor: AppColors.skyAccent,
                  subtitle: '↓ 8% vs last month',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: TollStatTile(
                  label: 'Total tolls',
                  value: '7',
                  icon: Icons.local_activity_outlined,
                  accentColor: AppColors.tealAccent,
                  subtitle: 'Across 3 routes',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Monthly spend'),
          const SizedBox(height: 12),
          TollCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Last 5 months', style: textTheme.bodySmall),
                const SizedBox(height: 18),
                SizedBox(
                  height: 160,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _monthlyData.map((entry) {
                      final (month, ratio, amount) = entry;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(amount, style: textTheme.labelSmall),
                          const SizedBox(height: 6),
                          Container(
                            width: 34,
                            height: 100 * ratio,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [AppColors.skyAccent, AppColors.navy700],
                              ),
                              borderRadius: BorderRadius.circular(10),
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
          const TollSectionHeader(title: 'Top highway'),
          const SizedBox(height: 12),
          TollCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Mumbai → Pune Expressway', style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text('₹320 spent · 35% of monthly tolls', style: textTheme.bodySmall),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: const LinearProgressIndicator(
                    value: 0.35,
                    minHeight: 8,
                    color: AppColors.tealAccent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
