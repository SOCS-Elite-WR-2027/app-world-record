import 'package:material_ui/material_ui.dart';

import '../models/saved_route.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class SavedRoutesScreen extends StatefulWidget {
  const SavedRoutesScreen({super.key});

  @override
  State<SavedRoutesScreen> createState() => _SavedRoutesScreenState();
}

class _SavedRoutesScreenState extends State<SavedRoutesScreen> {
  final List<SavedRoute> _routes = [
    const SavedRoute(
      id: 'rt1',
      source: 'Mumbai',
      destination: 'Pune Expressway',
      distanceKm: 148,
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      tollExpense: 320,
      altTollExpense: 410,
      lastUsed: '29 Dec 2026',
      usageCount: 12,
    ),
    const SavedRoute(
      id: 'rt2',
      source: 'Delhi',
      destination: 'Agra (Yamuna Exp)',
      distanceKm: 205,
      vehicleReg: 'DL 04 CD 5678',
      vehicleClass: 'LCV',
      tollExpense: 415,
      altTollExpense: 490,
      lastUsed: '24 Dec 2026',
      usageCount: 5,
    ),
    const SavedRoute(
      id: 'rt3',
      source: 'Bengaluru',
      destination: 'Mysuru Exp',
      distanceKm: 142,
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      tollExpense: 170,
      altTollExpense: 230,
      lastUsed: '18 Dec 2026',
      usageCount: 8,
    ),
  ];

  void _showAddRouteSheet() {
    final sourceCtrl = TextEditingController();
    final destCtrl = TextEditingController();
    final distCtrl = TextEditingController(text: '120');
    final tollCtrl = TextEditingController(text: '210');
    final altCtrl = TextEditingController(text: '280');
    var selectedVehicle = 'MH 12 AB 1234 · Car / SUV';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                4,
                20,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Save new route', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 14),
                    TextField(
                      controller: sourceCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Source',
                        prefixIcon: Icon(Icons.my_location_rounded),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: destCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Destination',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue: selectedVehicle,
                      decoration: const InputDecoration(
                        labelText: 'Vehicle',
                        prefixIcon: Icon(Icons.directions_car_rounded),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'MH 12 AB 1234 · Car / SUV', child: Text('MH 12 AB 1234 · Car / SUV')),
                        DropdownMenuItem(value: 'DL 04 CD 5678 · LCV', child: Text('DL 04 CD 5678 · LCV')),
                      ],
                      onChanged: (v) {
                        if (v != null) setModalState(() => selectedVehicle = v);
                      },
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: distCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Distance (km)'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: tollCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Toll (₹)'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: altCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Alt route (₹)'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: () {
                        if (sourceCtrl.text.trim().isEmpty || destCtrl.text.trim().isEmpty) return;
                        final parts = selectedVehicle.split(' · ');
                        final route = SavedRoute(
                          id: 'rt-${DateTime.now().millisecondsSinceEpoch}',
                          source: sourceCtrl.text.trim(),
                          destination: destCtrl.text.trim(),
                          distanceKm: int.tryParse(distCtrl.text) ?? 0,
                          vehicleReg: parts.first,
                          vehicleClass: parts.length > 1 ? parts.last : 'Car / SUV',
                          tollExpense: double.tryParse(tollCtrl.text) ?? 0,
                          altTollExpense: double.tryParse(altCtrl.text) ?? 0,
                          lastUsed: '31 Dec 2026',
                          usageCount: 1,
                        );
                        setState(() => _routes.insert(0, route));
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.bookmark_add_outlined),
                      label: const Text('Save route'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.navy800,
                        foregroundColor: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final totalSavings = _routes.fold<double>(0, (sum, r) => sum + (r.savings > 0 ? r.savings : 0));

    return Scaffold(
      appBar: AppBar(title: const Text('Saved routes')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddRouteSheet,
        backgroundColor: AppColors.navy800,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Save route'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
        children: [
          TollGradientCard(
            child: Row(
              children: [
                const TollIconBadge(
                  icon: Icons.compare_arrows_rounded,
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
                        '${_routes.length} Saved routes',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Est. savings vs alternate routes: ₹${totalSavings.toStringAsFixed(0)}',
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
          const TollSectionHeader(title: 'Route history & comparison'),
          const SizedBox(height: 12),
          for (final route in _routes) ...[
            TollCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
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
                            Text(route.routeLabel, style: textTheme.titleMedium),
                            const SizedBox(height: 2),
                            Text(
                              '${route.distanceKm} km · ${route.vehicleReg} · ${route.vehicleClass}',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _routes.remove(route)),
                        icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error, size: 20),
                        tooltip: 'Delete route',
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Primary toll', style: textTheme.labelSmall),
                          Text(
                            '₹${route.tollExpense.toStringAsFixed(0)}',
                            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Alternate route', style: textTheme.labelSmall),
                          Text(
                            '₹${route.altTollExpense.toStringAsFixed(0)}',
                            style: textTheme.titleMedium,
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          route.savings >= 0
                              ? 'SAVE ₹${route.savings.toStringAsFixed(0)}'
                              : '+₹${(-route.savings).toStringAsFixed(0)}',
                          style: const TextStyle(
                            color: AppColors.success,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Last used: ${route.lastUsed} · ${route.usageCount} trip(s)',
                    style: textTheme.labelSmall,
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
