import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class _TransactionItem {
  const _TransactionItem({
    required this.plaza,
    required this.time,
    required this.amount,
    required this.isCredit,
    required this.status,
  });

  final String plaza;
  final String time;
  final String amount;
  final bool isCredit;
  final String status;
}

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _selectedFilter = 'All';

  static const _filters = ['All', 'Tolls', 'Recharges'];

  static const _items = [
    _TransactionItem(
      plaza: 'Khalapur Toll Plaza',
      time: '29 Dec · 09:42 AM',
      amount: '-₹240',
      isCredit: false,
      status: 'Paid via FASTag',
    ),
    _TransactionItem(
      plaza: 'Talegaon Toll Plaza',
      time: '29 Dec · 10:35 AM',
      amount: '-₹80',
      isCredit: false,
      status: 'Paid via FASTag',
    ),
    _TransactionItem(
      plaza: 'FASTag Wallet Recharge',
      time: '27 Dec · 06:18 PM',
      amount: '+₹1,000',
      isCredit: true,
      status: 'UPI · Success',
    ),
    _TransactionItem(
      plaza: 'Jewar Toll Plaza',
      time: '24 Dec · 07:15 AM',
      amount: '-₹185',
      isCredit: false,
      status: 'Paid via FASTag',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filtered = _items.where((item) {
      if (_selectedFilter == 'Tolls') return !item.isCredit;
      if (_selectedFilter == 'Recharges') return item.isCredit;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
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
          for (final item in filtered) ...[
            TollCard(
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
                        Text('${item.time} · ${item.status}', style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    item.amount,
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
