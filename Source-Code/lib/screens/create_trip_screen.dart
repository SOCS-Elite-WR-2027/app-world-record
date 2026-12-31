import 'package:material_ui/material_ui.dart';

import '../models/trip.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';

class CreateTripScreen extends StatefulWidget {
  const CreateTripScreen({super.key});

  @override
  State<CreateTripScreen> createState() => _CreateTripScreenState();
}

class _CreateTripScreenState extends State<CreateTripScreen> {
  final _formKey = GlobalKey<FormState>();
  final _originController = TextEditingController();
  final _destinationController = TextEditingController();
  final _distanceController = TextEditingController(text: '148');
  final _tollsController = TextEditingController(text: '2');
  final _expenseController = TextEditingController(text: '320');

  String _selectedVehicle = 'MH 12 AB 1234 · Car / SUV';

  static const _vehicles = [
    'MH 12 AB 1234 · Car / SUV',
    'DL 04 CD 5678 · LCV',
  ];

  @override
  void dispose() {
    _originController.dispose();
    _destinationController.dispose();
    _distanceController.dispose();
    _tollsController.dispose();
    _expenseController.dispose();
    super.dispose();
  }

  void _create() {
    if (!_formKey.currentState!.validate()) return;
    final parts = _selectedVehicle.split(' · ');
    final now = DateTime.now();
    final dateLabel = '${now.day.toString().padLeft(2, '0')} Dec ${now.year}';

    final trip = Trip(
      id: 'TRP-${now.millisecondsSinceEpoch}',
      origin: _originController.text.trim(),
      destination: _destinationController.text.trim(),
      vehicleReg: parts.first,
      vehicleClass: parts.length > 1 ? parts.last : 'Car / SUV',
      date: dateLabel,
      distanceKm: int.tryParse(_distanceController.text.trim()) ?? 0,
      tollsCount: int.tryParse(_tollsController.text.trim()) ?? 0,
      tollExpense: double.tryParse(_expenseController.text.trim()) ?? 0,
      status: TripStatus.active,
    );
    Navigator.of(context).pop(trip);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create trip')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Form(
            key: _formKey,
            child: TollCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _originController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Starting point',
                      hintText: 'e.g., Mumbai',
                      prefixIcon: Icon(Icons.my_location_rounded),
                    ),
                    validator: (v) =>
                        (v?.trim().isEmpty ?? true) ? 'Enter a starting point' : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _destinationController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Destination',
                      hintText: 'e.g., Pune',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                    validator: (v) =>
                        (v?.trim().isEmpty ?? true) ? 'Enter a destination' : null,
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedVehicle,
                    decoration: const InputDecoration(
                      labelText: 'Select vehicle',
                      prefixIcon: Icon(Icons.directions_car_rounded),
                    ),
                    items: _vehicles
                        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _selectedVehicle = value);
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _distanceController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Distance (km)',
                            prefixIcon: Icon(Icons.straighten_rounded),
                          ),
                          validator: (v) =>
                              (int.tryParse(v ?? '') ?? 0) <= 0 ? 'Invalid' : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _tollsController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Toll plazas',
                            prefixIcon: Icon(Icons.toll_rounded),
                          ),
                          validator: (v) =>
                              (int.tryParse(v ?? '') ?? -1) < 0 ? 'Invalid' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _expenseController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Estimated toll expense (₹)',
                      prefixIcon: Icon(Icons.currency_rupee_rounded),
                    ),
                    validator: (v) =>
                        (double.tryParse(v ?? '') ?? -1) < 0 ? 'Enter a valid amount' : null,
                  ),
                  const SizedBox(height: 22),
                  FilledButton.icon(
                    onPressed: _create,
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start trip'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.navy800,
                      foregroundColor: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
