import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class _TripItem {
  const _TripItem({
    required this.route,
    required this.date,
    required this.distance,
    required this.tollsCount,
    required this.amount,
    required this.vehicle,
  });

  final String route;
  final String date;
  final String distance;
  final int tollsCount;
  final String amount;
  final String vehicle;
}

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  static const _trips = [
    _TripItem(
      route: 'Mumbai → Pune Expressway',
      date: '29 Dec 2026',
      distance: '148 km',
      tollsCount: 2,
      amount: '₹320',
      vehicle: 'Car / SUV',
    ),
    _TripItem(
      route: 'Delhi → Agra (Yamuna Exp)',
      date: '24 Dec 2026',
      distance: '205 km',
      tollsCount: 3,
      amount: '₹415',
      vehicle: 'Car / SUV',
    ),
    _TripItem(
      route: 'Bengaluru → Mysuru Exp',
      date: '18 Dec 2026',
      distance: '142 km',
      tollsCount: 2,
      amount: '₹170',
      vehicle: 'Car / SUV',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Trips')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          TollGradientCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'TOTAL THIS MONTH',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.72),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        '3 Trips · 495 km',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Total tolls estimated: ₹905',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.8),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const TollIconBadge(
                  icon: Icons.alt_route_rounded,
                  color: AppColors.white,
                  backgroundColor: Color(0x2EFFFFFF),
                  size: 52,
                  iconSize: 26,
                  radius: 16,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Recent journeys'),
          const SizedBox(height: 12),
          for (final trip in _trips) ...[
            TollCard(
              child: Row(
                children: [
                  const TollIconBadge(
                    icon: Icons.route_rounded,
                    color: AppColors.skyAccent,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(trip.route, style: textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          '${trip.date} · ${trip.distance} · ${trip.tollsCount} tolls',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        trip.amount,
                        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(trip.vehicle, style: textTheme.labelSmall),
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
