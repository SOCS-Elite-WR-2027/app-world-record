import 'package:material_ui/material_ui.dart';

import '../models/trip.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';
import 'create_trip_screen.dart';

class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  String _filter = 'All';

  final List<Trip> _trips = [
    const Trip(
      id: 't1',
      origin: 'Mumbai',
      destination: 'Pune Expressway',
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      date: '29 Dec 2026',
      distanceKm: 148,
      tollsCount: 2,
      tollExpense: 320,
      status: TripStatus.completed,
    ),
    const Trip(
      id: 't2',
      origin: 'Delhi',
      destination: 'Agra (Yamuna Exp)',
      vehicleReg: 'DL 04 CD 5678',
      vehicleClass: 'LCV',
      date: '24 Dec 2026',
      distanceKm: 205,
      tollsCount: 3,
      tollExpense: 415,
      status: TripStatus.completed,
    ),
    const Trip(
      id: 't3',
      origin: 'Bengaluru',
      destination: 'Mysuru Exp',
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      date: '18 Dec 2026',
      distanceKm: 142,
      tollsCount: 2,
      tollExpense: 170,
      status: TripStatus.completed,
    ),
  ];

  static const _filters = ['All', 'Active', 'Completed'];

  Future<void> _createTrip() async {
    final created = await Navigator.of(context).push<Trip>(
      MaterialPageRoute(builder: (_) => const CreateTripScreen()),
    );
    if (created == null || !mounted) return;
    setState(() => _trips.insert(0, created));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Trip started: ${created.routeLabel}')),
    );
  }

  void _completeTrip(Trip trip) {
    setState(() {
      final index = _trips.indexWhere((t) => t.id == trip.id);
      if (index != -1) {
        _trips[index] = trip.copyWith(status: TripStatus.completed);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Trip completed: ${trip.routeLabel}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final totalDistance = _trips.fold<int>(0, (sum, t) => sum + t.distanceKm);
    final totalExpense = _trips.fold<double>(0, (sum, t) => sum + t.tollExpense);

    final filtered = _trips.where((t) {
      if (_filter == 'Active') return t.isActive;
      if (_filter == 'Completed') return !t.isActive;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Trips')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createTrip,
        backgroundColor: AppColors.navy800,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_road_rounded),
        label: const Text('New trip'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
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
                      Text(
                        '${_trips.length} Trips · $totalDistance km',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Total toll expenses: ₹${totalExpense.toStringAsFixed(0)}',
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
          const SizedBox(height: 18),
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
          const TollSectionHeader(title: 'Recent journeys'),
          const SizedBox(height: 12),
          for (final trip in filtered) ...[
            TollCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TollIconBadge(
                        icon: trip.isActive ? Icons.navigation_rounded : Icons.route_rounded,
                        color: trip.isActive ? AppColors.tealAccent : AppColors.skyAccent,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(trip.routeLabel, style: textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              '${trip.date} · ${trip.distanceKm} km · ${trip.tollsCount} tolls',
                              style: textTheme.bodySmall,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${trip.vehicleReg} · ${trip.vehicleClass}',
                              style: textTheme.labelSmall?.copyWith(color: AppColors.skyAccent),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '₹${trip.tollExpense.toStringAsFixed(0)}',
                            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: (trip.isActive ? AppColors.tealAccent : AppColors.navy500)
                                  .withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              trip.isActive ? 'ACTIVE' : 'DONE',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: trip.isActive ? AppColors.tealAccent : AppColors.navy500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (trip.isActive) ...[
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.icon(
                        onPressed: () => _completeTrip(trip),
                        icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
                        label: const Text('Complete trip'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.tealAccent,
                          foregroundColor: AppColors.white,
                        ),
                      ),
                    ),
                  ],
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
