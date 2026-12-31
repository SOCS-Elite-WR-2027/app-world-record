import 'package:material_ui/material_ui.dart';

import '../models/vehicle.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import 'vehicle_form_screen.dart';

class VehiclesScreen extends StatefulWidget {
  const VehiclesScreen({super.key});

  @override
  State<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends State<VehiclesScreen> {
  final List<Vehicle> _vehicles = [
    const Vehicle(
      id: 'v1',
      registrationNumber: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      modelName: 'Hyundai Creta',
      fastagId: '34161FA820329A01',
      issuerBank: 'HDFC Bank',
      isPrimary: true,
    ),
    const Vehicle(
      id: 'v2',
      registrationNumber: 'DL 04 CD 5678',
      vehicleClass: 'LCV',
      modelName: 'Tata Ace Gold',
      fastagId: '34161FA820329B02',
      issuerBank: 'ICICI Bank',
      isPrimary: false,
    ),
  ];

  void _applyPrimary(String id) {
    for (var i = 0; i < _vehicles.length; i++) {
      _vehicles[i] = _vehicles[i].copyWith(isPrimary: _vehicles[i].id == id);
    }
  }

  Future<void> _addVehicle() async {
    final added = await Navigator.of(context).push<Vehicle>(
      MaterialPageRoute(builder: (_) => const VehicleFormScreen()),
    );
    if (added == null || !mounted) return;
    setState(() {
      _vehicles.add(added);
      if (added.isPrimary || _vehicles.length == 1) {
        _applyPrimary(added.id);
      }
    });
  }

  Future<void> _editVehicle(Vehicle vehicle) async {
    final updated = await Navigator.of(context).push<Vehicle>(
      MaterialPageRoute(builder: (_) => VehicleFormScreen(existing: vehicle)),
    );
    if (updated == null || !mounted) return;
    setState(() {
      final index = _vehicles.indexWhere((v) => v.id == vehicle.id);
      if (index != -1) _vehicles[index] = updated;
      if (updated.isPrimary) _applyPrimary(updated.id);
    });
  }

  Future<void> _deleteVehicle(Vehicle vehicle) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete vehicle?'),
        content: Text('Remove ${vehicle.registrationNumber} and its FASTag details?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _vehicles.removeWhere((v) => v.id == vehicle.id);
      if (vehicle.isPrimary && _vehicles.isNotEmpty) {
        _applyPrimary(_vehicles.first.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Vehicles & FASTag')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addVehicle,
        backgroundColor: AppColors.navy800,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add vehicle'),
      ),
      body: _vehicles.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const TollIconBadge(
                    icon: Icons.directions_car_outlined,
                    color: AppColors.navy500,
                    size: 64,
                    iconSize: 30,
                  ),
                  const SizedBox(height: 12),
                  Text('No vehicles added', style: textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text('Tap Add vehicle to link your FASTag', style: textTheme.bodySmall),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
              itemCount: _vehicles.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final v = _vehicles[index];
                return TollCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          TollIconBadge(
                            icon: Icons.directions_car_rounded,
                            color: v.isPrimary ? AppColors.tealAccent : AppColors.skyAccent,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(v.registrationNumber, style: textTheme.titleMedium),
                                    if (v.isPrimary) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: AppColors.tealAccent.withValues(alpha: 0.14),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: const Text(
                                          'PRIMARY',
                                          style: TextStyle(
                                            color: AppColors.tealAccent,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text('${v.modelName} · ${v.vehicleClass}', style: textTheme.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Divider(),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(Icons.nfc_rounded, size: 16, color: AppColors.navy500),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text('FASTag: ${v.fastagId}', style: textTheme.labelMedium),
                          ),
                          Text(v.issuerBank, style: textTheme.bodySmall),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton.icon(
                            onPressed: () => _editVehicle(v),
                            icon: const Icon(Icons.edit_outlined, size: 18),
                            label: const Text('Edit'),
                          ),
                          TextButton.icon(
                            onPressed: () => _deleteVehicle(v),
                            icon: const Icon(Icons.delete_outline_rounded, size: 18, color: AppColors.error),
                            label: const Text('Delete', style: TextStyle(color: AppColors.error)),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
