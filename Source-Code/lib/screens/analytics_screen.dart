import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_section_header.dart';
import '../widgets/toll_stat_tile.dart';

class _PeriodStats {
  const _PeriodStats({
    required this.totalSpend,
    required this.avgPerTrip,
    required this.tollsCount,
    required this.bars,
    required this.subtitle,
  });

  final String totalSpend;
  final String avgPerTrip;
  final String tollsCount;
  final List<(String, double, String)> bars;
  final String subtitle;
}

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _period = 'Monthly';

  static const _periodData = {
    'Weekly': _PeriodStats(
      totalSpend: '₹505',
      avgPerTrip: '₹252',
      tollsCount: '3',
      subtitle: 'Last 7 days',
      bars: [
        ('Mon', 0.25, '₹80'),
        ('Tue', 0.0, '₹0'),
        ('Wed', 0.65, '₹185'),
        ('Thu', 0.0, '₹0'),
        ('Fri', 0.85, '₹240'),
        ('Sat', 0.0, '₹0'),
        ('Sun', 0.0, '₹0'),
      ],
    ),
    'Monthly': _PeriodStats(
      totalSpend: '₹905',
      avgPerTrip: '₹302',
      tollsCount: '7',
      subtitle: 'Last 5 months',
      bars: [
        ('Aug', 0.42, '₹540'),
        ('Sep', 0.58, '₹760'),
        ('Oct', 0.35, '₹420'),
        ('Nov', 0.72, '₹980'),
        ('Dec', 0.66, '₹905'),
      ],
    ),
    'Yearly': _PeriodStats(
      totalSpend: '₹8,420',
      avgPerTrip: '₹290',
      tollsCount: '48',
      subtitle: 'Last 4 years',
      bars: [
        ('2023', 0.52, '₹5.2k'),
        ('2024', 0.71, '₹7.1k'),
        ('2025', 0.90, '₹9.0k'),
        ('2026', 0.84, '₹8.4k'),
      ],
    ),
  };

  static const _vehicleBreakdown = [
    ('Hyundai Creta (MH 12 AB 1234)', 0.68, '₹615', AppColors.skyAccent),
    ('Tata Ace Gold (DL 04 CD 5678)', 0.32, '₹290', AppColors.tealAccent),
  ];

  static const _routeBreakdown = [
    ('Mumbai → Pune Expressway', 0.44, '₹320', AppColors.navy600),
    ('Delhi → Agra (Yamuna Exp)', 0.38, '₹415', AppColors.skyAccent),
    ('Bengaluru → Mysuru Exp', 0.18, '₹170', AppColors.amberAccent),
  ];

  static const _plazaBreakdown = [
    ('Khalapur Toll Plaza', 0.48, '₹240', AppColors.tealAccent),
    ('Jewar Toll Plaza', 0.36, '₹185', AppColors.navy500),
    ('Talegaon Toll Plaza', 0.16, '₹80', AppColors.skyAccent),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final stats = _periodData[_period]!;

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Wrap(
            spacing: 8,
            children: _periodData.keys.map((p) {
              return ChoiceChip(
                label: Text(p),
                selected: _period == p,
                onSelected: (_) => setState(() => _period = p),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: TollStatTile(
                  label: '$_period spend',
                  value: stats.totalSpend,
                  icon: Icons.account_balance_wallet_outlined,
                  accentColor: AppColors.skyAccent,
                  subtitle: 'Avg ${stats.avgPerTrip}/trip',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TollStatTile(
                  label: 'Total tolls',
                  value: stats.tollsCount,
                  icon: Icons.local_activity_outlined,
                  accentColor: AppColors.tealAccent,
                  subtitle: stats.subtitle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          TollSectionHeader(title: '$_period spending trend'),
          const SizedBox(height: 12),
          TollCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(stats.subtitle, style: textTheme.bodySmall),
                const SizedBox(height: 18),
                SizedBox(
                  height: 160,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: stats.bars.map((entry) {
                      final (label, ratio, amount) = entry;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(amount, style: textTheme.labelSmall),
                          const SizedBox(height: 6),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 280),
                            width: stats.bars.length > 5 ? 24 : 34,
                            height: ratio == 0 ? 6 : 100 * ratio,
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
                          Text(label, style: textTheme.labelMedium),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Vehicle-wise spending'),
          const SizedBox(height: 12),
          _BreakdownCard(items: _vehicleBreakdown, textTheme: textTheme),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Route-wise spending'),
          const SizedBox(height: 12),
          _BreakdownCard(items: _routeBreakdown, textTheme: textTheme),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Toll plaza-wise spending'),
          const SizedBox(height: 12),
          _BreakdownCard(items: _plazaBreakdown, textTheme: textTheme),
        ],
      ),
    );
  }
}

class _BreakdownCard extends StatelessWidget {
  const _BreakdownCard({
    required this.items,
    required this.textTheme,
  });

  final List<(String, double, String, Color)> items;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return TollCard(
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    items[i].$1,
                    style: textTheme.titleSmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  items[i].$3,
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: items[i].$2,
                minHeight: 8,
                color: items[i].$4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
