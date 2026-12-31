import 'package:material_ui/material_ui.dart';

import '../models/dispute.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';

class CreateDisputeScreen extends StatefulWidget {
  const CreateDisputeScreen({super.key});

  @override
  State<CreateDisputeScreen> createState() => _CreateDisputeScreenState();
}

class _CreateDisputeScreenState extends State<CreateDisputeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();

  String _selectedTx = 'TXN-2026-9081 · Khalapur Toll Plaza · ₹240';
  String _selectedReason = 'Duplicate deduction';
  final List<String> _attachments = [];

  static const _transactions = [
    'TXN-2026-9081 · Khalapur Toll Plaza · ₹240',
    'TXN-2026-9082 · Talegaon Toll Plaza · ₹80',
    'TXN-2026-9012 · Jewar Toll Plaza · ₹185',
  ];

  static const _reasons = [
    'Duplicate deduction',
    'Wrong amount charged',
    'Vehicle not at plaza',
    'Delayed / double debit',
    'Other',
  ];

  static const _evidenceOptions = [
    'Toll receipt photo',
    'Bank SMS screenshot',
    'GPS trip log',
    'Vehicle RC copy',
  ];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _addAttachment(String name) {
    if (_attachments.contains(name)) return;
    setState(() => _attachments.add(name));
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final parts = _selectedTx.split(' · ');
    final amountStr = parts.last.replaceAll('₹', '');
    final now = DateTime.now();

    final dispute = Dispute(
      id: 'DSP-${now.millisecondsSinceEpoch.toString().substring(7)}',
      transactionId: parts.first,
      plaza: parts[1],
      amount: double.tryParse(amountStr) ?? 0,
      vehicleReg: 'MH 12 AB 1234',
      reason: _selectedReason,
      notes: _notesController.text.trim(),
      attachments: List.of(_attachments),
      createdAt: '${now.day.toString().padLeft(2, '0')} Dec ${now.year}',
      status: DisputeStatus.submitted,
    );
    Navigator.of(context).pop(dispute);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Raise dispute')),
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
                  DropdownButtonFormField<String>(
                    initialValue: _selectedTx,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Select transaction',
                      prefixIcon: Icon(Icons.receipt_long_rounded),
                    ),
                    items: _transactions
                        .map((t) => DropdownMenuItem(value: t, child: Text(t, overflow: TextOverflow.ellipsis)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedTx = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedReason,
                    decoration: const InputDecoration(
                      labelText: 'Complaint reason',
                      prefixIcon: Icon(Icons.report_problem_outlined),
                    ),
                    items: _reasons
                        .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _selectedReason = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Additional details',
                      hintText: 'Describe what happened...',
                      alignLabelWithHint: true,
                    ),
                    validator: (v) =>
                        (v?.trim().length ?? 0) < 6 ? 'Please add a short explanation' : null,
                  ),
                  const SizedBox(height: 18),
                  Text('Evidence attachments', style: textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _evidenceOptions.map((option) {
                      final added = _attachments.contains(option);
                      return FilterChip(
                        label: Text(option),
                        selected: added,
                        avatar: Icon(
                          added ? Icons.check_circle_rounded : Icons.attach_file_rounded,
                          size: 16,
                        ),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _addAttachment(option);
                            } else {
                              _attachments.remove(option);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.send_rounded),
                    label: const Text('Submit dispute'),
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
