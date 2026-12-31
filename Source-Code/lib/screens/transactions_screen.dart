import 'package:material_ui/material_ui.dart';

import '../models/toll_transaction.dart';
import '../services/duplicate_detector_service.dart';
import '../services/suspicious_detector_service.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';
import 'duplicate_review_screen.dart';
import 'import_export_screen.dart';
import 'suspicious_alerts_screen.dart';
import 'transaction_detail_screen.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'All';
  String _query = '';

  static const _filters = ['All', 'Tolls', 'Recharges'];

  static const _items = [
    TollTransaction(
      id: 'TXN-2026-9081',
      plaza: 'Khalapur Toll Plaza',
      location: 'Mumbai–Pune Expressway, MH',
      amount: 240,
      date: '29 Dec 2026',
      time: '09:42 AM',
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      isCredit: false,
      status: 'Paid via FASTag',
      fastagId: '34161FA820329A01',
      paymentMode: 'FASTag Wallet',
    ),
    TollTransaction(
      id: 'TXN-2026-9082',
      plaza: 'Talegaon Toll Plaza',
      location: 'Mumbai–Pune Expressway, MH',
      amount: 80,
      date: '29 Dec 2026',
      time: '10:35 AM',
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      isCredit: false,
      status: 'Paid via FASTag',
      fastagId: '34161FA820329A01',
      paymentMode: 'FASTag Wallet',
    ),
    TollTransaction(
      id: 'TXN-2026-9040',
      plaza: 'FASTag Wallet Recharge',
      location: 'Online · HDFC Bank',
      amount: 1000,
      date: '27 Dec 2026',
      time: '06:18 PM',
      vehicleReg: 'MH 12 AB 1234',
      vehicleClass: 'Car / SUV',
      isCredit: true,
      status: 'Success',
      fastagId: '34161FA820329A01',
      paymentMode: 'UPI',
    ),
    TollTransaction(
      id: 'TXN-2026-9012',
      plaza: 'Jewar Toll Plaza',
      location: 'Yamuna Expressway, UP',
      amount: 185,
      date: '24 Dec 2026',
      time: '07:15 AM',
      vehicleReg: 'DL 04 CD 5678',
      vehicleClass: 'LCV',
      isCredit: false,
      status: 'Paid via FASTag',
      fastagId: '34161FA820329B02',
      paymentMode: 'FASTag Wallet',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final q = _query.trim().toLowerCase();

    final filtered = _items.where((item) {
      if (_selectedFilter == 'Tolls' && item.isCredit) return false;
      if (_selectedFilter == 'Recharges' && !item.isCredit) return false;
      if (q.isEmpty) return true;
      return item.plaza.toLowerCase().contains(q) ||
          item.vehicleReg.toLowerCase().contains(q) ||
          item.id.toLowerCase().contains(q);
    }).toList();

    final duplicates = DuplicateDetectorService().detect(_items);
    final assessments = SuspiciousDetectorService().assessAll(_items);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ImportExportScreen(existingTransactions: _items),
                ),
              );
            },
            icon: const Icon(Icons.import_export_rounded),
            tooltip: 'Import / Export',
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => SuspiciousAlertsScreen(assessments: assessments),
                ),
              );
            },
            icon: const Icon(Icons.shield_outlined),
            tooltip: 'Verify deductions',
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DuplicateReviewScreen(flags: duplicates),
                ),
              );
            },
            icon: const Icon(Icons.fact_check_outlined),
            tooltip: 'Check duplicates',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search plaza, vehicle, or ID...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: _filters.map((filter) {
              return ChoiceChip(
                label: Text(filter),
                selected: _selectedFilter == filter,
                onSelected: (_) => setState(() => _selectedFilter = filter),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          TollSectionHeader(title: '${filtered.length} records'),
          const SizedBox(height: 12),
          if (filtered.isEmpty)
            TollCard(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Text('No matching transactions', style: textTheme.bodyMedium),
                ),
              ),
            )
          else
            for (final item in filtered) ...[
              TollCard(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TransactionDetailScreen(transaction: item),
                    ),
                  );
                },
                child: Row(
                  children: [
                    TollIconBadge(
                      icon: item.isCredit
                          ? Icons.add_circle_outline_rounded
                          : Icons.toll_rounded,
                      color: item.isCredit ? AppColors.success : AppColors.navy600,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.plaza, style: textTheme.titleMedium),
                          const SizedBox(height: 3),
                          Text(
                            '${item.date} · ${item.time}',
                            style: textTheme.bodySmall,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.vehicleReg,
                            style: textTheme.labelSmall?.copyWith(color: AppColors.skyAccent),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      item.formattedAmount,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: item.isCredit ? AppColors.success : null,
                      ),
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
