import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_icon_badge.dart';
import '../widgets/toll_section_header.dart';

class HelpCentreScreen extends StatefulWidget {
  const HelpCentreScreen({super.key});

  @override
  State<HelpCentreScreen> createState() => _HelpCentreScreenState();
}

class _HelpCentreScreenState extends State<HelpCentreScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();
  String _category = 'FASTag Balance';
  String? _submittedTicketId;

  static const _faqs = [
    (
      'How does TollMate detect duplicate deductions?',
      'We compare transaction reference IDs, vehicle registration, toll plaza, amount, date, and time to flag probable double debits for review.'
    ),
    (
      'Can I use TollMate offline?',
      'Yes. Your preferences, alert thresholds, and local records work offline and stay isolated on your device.'
    ),
    (
      'What happens if my FASTag balance is low?',
      'You receive configurable low-balance and critical-balance warnings so you can recharge before crossing a plaza and avoid double toll penalties.'
    ),
  ];

  static const _guides = [
    ('Linking your FASTag', 'Go to Profile → Primary vehicle → Add vehicle, enter your registration number, FASTag ID, and issuer bank.', Icons.nfc_rounded, AppColors.skyAccent),
    ('Saving on return trips', 'Many NHAI plazas offer discounted return fares within 24 hours. Use Saved Routes to compare expressway vs alternate tolls.', Icons.compare_arrows_rounded, AppColors.tealAccent),
    ('Managing alerts', 'Open Settings → Notification preferences to adjust low and critical balance thresholds anytime.', Icons.notifications_active_outlined, AppColors.amberAccent),
  ];

  static const _troubleshooting = [
    ('Double debit at plaza', 'Run Check duplicates in the Transactions tab and raise a dispute with your SMS screenshot or receipt.'),
    ('Recharge not reflected', 'Wait up to 15 minutes for issuer bank sync, then check Transactions → Recharges.'),
    ('Tag not reading at lane', 'Ensure windshield placement is clear of metal tints and verify tag status is Active with your issuer bank.'),
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submitSupportForm() {
    if (!_formKey.currentState!.validate()) return;
    final id = 'SUP-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    setState(() => _submittedTicketId = id);
    _subjectController.clear();
    _messageController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Support request $id submitted')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Help centre')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          TollGradientCard(
            child: Row(
              children: [
                const TollIconBadge(
                  icon: Icons.support_agent_rounded,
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
                      const Text(
                        'How can we help?',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'FAQs, FASTag guides, troubleshooting & support',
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
          const TollSectionHeader(title: 'Frequently asked questions'),
          const SizedBox(height: 12),
          TollCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < _faqs.length; i++) ...[
                  if (i > 0) const Divider(),
                  ExpansionTile(
                    title: Text(_faqs[i].$1, style: textTheme.titleSmall),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(_faqs[i].$2, style: textTheme.bodySmall),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'FASTag guides'),
          const SizedBox(height: 12),
          for (final g in _guides) ...[
            TollCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TollIconBadge(icon: g.$3, color: g.$4),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(g.$1, style: textTheme.titleSmall),
                        const SizedBox(height: 4),
                        Text(g.$2, style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 18),
          const TollSectionHeader(title: 'Troubleshooting'),
          const SizedBox(height: 12),
          TollCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            child: Column(
              children: [
                for (var i = 0; i < _troubleshooting.length; i++) ...[
                  if (i > 0) const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.build_circle_outlined, size: 20, color: AppColors.navy500),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_troubleshooting[i].$1, style: textTheme.titleSmall),
                              const SizedBox(height: 2),
                              Text(_troubleshooting[i].$2, style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'How to raise a dispute'),
          const SizedBox(height: 12),
          TollCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('1. Open Profile → Disputes & claims.', style: textTheme.bodySmall),
                const SizedBox(height: 6),
                Text('2. Tap Raise dispute and select the transaction.', style: textTheme.bodySmall),
                const SizedBox(height: 6),
                Text('3. Choose a reason and attach receipt/SMS evidence.', style: textTheme.bodySmall),
                const SizedBox(height: 6),
                Text('4. Submit and track status until resolved.', style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Contact support'),
          const SizedBox(height: 12),
          TollCard(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_submittedTicketId != null) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Ticket $_submittedTicketId received. We will reply shortly.',
                        style: textTheme.bodySmall?.copyWith(color: AppColors.success, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                  DropdownButtonFormField<String>(
                    initialValue: _category,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      prefixIcon: Icon(Icons.category_outlined),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'FASTag Balance', child: Text('FASTag Balance')),
                      DropdownMenuItem(value: 'Duplicate Deduction', child: Text('Duplicate Deduction')),
                      DropdownMenuItem(value: 'Dispute Help', child: Text('Dispute Help')),
                      DropdownMenuItem(value: 'Account / App', child: Text('Account / App')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _category = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Your email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    validator: (v) {
                      final email = v?.trim() ?? '';
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _subjectController,
                    decoration: const InputDecoration(
                      labelText: 'Subject',
                      prefixIcon: Icon(Icons.subject_rounded),
                    ),
                    validator: (v) => (v?.trim().length ?? 0) < 3 ? 'Enter a subject' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _messageController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Message',
                      hintText: 'Describe your issue...',
                      alignLabelWithHint: true,
                    ),
                    validator: (v) => (v?.trim().length ?? 0) < 8 ? 'Please add more details' : null,
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: _submitSupportForm,
                    icon: const Icon(Icons.send_rounded),
                    label: const Text('Submit request'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.navy800,
                      foregroundColor: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
