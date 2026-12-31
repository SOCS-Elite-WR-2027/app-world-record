import 'package:material_ui/material_ui.dart';

import '../models/vehicle.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';

class VehicleFormScreen extends StatefulWidget {
  const VehicleFormScreen({super.key, this.existing});

  final Vehicle? existing;

  @override
  State<VehicleFormScreen> createState() => _VehicleFormScreenState();
}

class _VehicleFormScreenState extends State<VehicleFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _regController;
  late final TextEditingController _modelController;
  late final TextEditingController _fastagController;
  late String _vehicleClass;
  late String _issuerBank;
  late bool _isPrimary;

  static const _classes = ['Car / SUV', 'LCV', 'Bus / Truck', 'Multi-Axle'];
  static const _issuers = [
    'HDFC Bank',
    'ICICI Bank',
    'SBI FASTag',
    'Axis Bank',
    'Paytm Payments Bank',
    'Kotak Mahindra Bank',
  ];

  @override
  void initState() {
    super.initState();
    final v = widget.existing;
    _regController = TextEditingController(text: v?.registrationNumber ?? '');
    _modelController = TextEditingController(text: v?.modelName ?? '');
    _fastagController = TextEditingController(text: v?.fastagId ?? '');
    _vehicleClass = v?.vehicleClass ?? _classes.first;
    _issuerBank = v?.issuerBank ?? _issuers.first;
    _isPrimary = v?.isPrimary ?? false;
  }

  @override
  void dispose() {
    _regController.dispose();
    _modelController.dispose();
    _fastagController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final vehicle = Vehicle(
      id: widget.existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      registrationNumber: _regController.text.trim().toUpperCase(),
      vehicleClass: _vehicleClass,
      modelName: _modelController.text.trim(),
      fastagId: _fastagController.text.trim().toUpperCase(),
      issuerBank: _issuerBank,
      isPrimary: _isPrimary,
    );
    Navigator.of(context).pop(vehicle);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit vehicle' : 'Add vehicle')),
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
                    controller: _regController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      labelText: 'Registration number',
                      hintText: 'MH 12 AB 1234',
                      prefixIcon: Icon(Icons.directions_car_rounded),
                    ),
                    validator: (v) =>
                        (v?.trim().length ?? 0) < 6 ? 'Enter a valid registration number' : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _modelController,
                    decoration: const InputDecoration(
                      labelText: 'Vehicle model',
                      hintText: 'e.g., Hyundai Creta',
                      prefixIcon: Icon(Icons.badge_outlined),
                    ),
                    validator: (v) => (v?.trim().isEmpty ?? true) ? 'Enter vehicle model' : null,
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: _vehicleClass,
                    decoration: const InputDecoration(
                      labelText: 'Vehicle class',
                      prefixIcon: Icon(Icons.local_shipping_outlined),
                    ),
                    items: _classes.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _vehicleClass = value);
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _fastagController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: const InputDecoration(
                      labelText: 'FASTag ID',
                      hintText: '34161FA82032...',
                      prefixIcon: Icon(Icons.nfc_rounded),
                    ),
                    validator: (v) =>
                        (v?.trim().length ?? 0) < 8 ? 'Enter a valid FASTag ID' : null,
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: _issuerBank,
                    decoration: const InputDecoration(
                      labelText: 'FASTag issuer bank',
                      prefixIcon: Icon(Icons.account_balance_outlined),
                    ),
                    items: _issuers.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _issuerBank = value);
                    },
                  ),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Set as primary vehicle'),
                    subtitle: const Text('Used by default for new toll estimates'),
                    value: _isPrimary,
                    onChanged: (val) => setState(() => _isPrimary = val),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _save,
                    icon: const Icon(Icons.save_outlined),
                    label: Text(isEdit ? 'Save changes' : 'Add vehicle'),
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
