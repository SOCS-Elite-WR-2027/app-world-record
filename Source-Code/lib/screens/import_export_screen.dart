import 'package:material_ui/material_ui.dart';

import '../models/toll_transaction.dart';
import '../services/report_service.dart';
import '../theme/app_colors.dart';
import '../widgets/toll_card.dart';
import '../widgets/toll_section_header.dart';

class ImportExportScreen extends StatefulWidget {
  const ImportExportScreen({super.key, required this.existingTransactions});

  final List<TollTransaction> existingTransactions;

  @override
  State<ImportExportScreen> createState() => _ImportExportScreenState();
}

class _ImportExportScreenState extends State<ImportExportScreen> {
  final _csvController = TextEditingController();
  final _service = ReportService();
  CsvImportResult? _result;

  @override
  void dispose() {
    _csvController.dispose();
    super.dispose();
  }

  void _runImport() {
    final result = _service.importCsv(
      _csvController.text,
      widget.existingTransactions,
    );
    setState(() => _result = result);
  }

  void _showExportPreview(String title, String content) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: SelectableText(
            content,
            style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$title generated successfully')),
              );
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Import & Export')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          const TollSectionHeader(title: 'CSV Transaction Import'),
          const SizedBox(height: 12),
          TollCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Paste CSV rows (12 columns) to validate and check for duplicates.',
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _csvController,
                  maxLines: 5,
                  style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
                  decoration: const InputDecoration(
                    hintText: 'id,plaza,location,amount,date,time,...',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        _csvController.text = ReportService.sampleCsv;
                        setState(() => _result = null);
                      },
                      child: const Text('Load sample'),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _runImport,
                        icon: const Icon(Icons.upload_file_rounded),
                        label: const Text('Validate & import'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.navy800,
                          foregroundColor: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                if (_result != null) ...[
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 12),
                  Text(
                    'Imported: ${_result!.imported.length} · Errors: ${_result!.errors.length} · Duplicates found: ${_result!.duplicates.length}',
                    style: textTheme.titleSmall,
                  ),
                  if (_result!.hasErrors) ...[
                    const SizedBox(height: 8),
                    for (final err in _result!.errors)
                      Text(
                        '• $err',
                        style: textTheme.bodySmall?.copyWith(color: AppColors.error),
                      ),
                  ],
                  if (_result!.duplicates.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    for (final dup in _result!.duplicates)
                      Text(
                        '• Duplicate: ${dup.reason}',
                        style: textTheme.bodySmall?.copyWith(color: AppColors.warning),
                      ),
                  ],
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          const TollSectionHeader(title: 'Export Reports'),
          const SizedBox(height: 12),
          TollCard(
            child: Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _showExportPreview(
                      'CSV Report',
                      _service.exportCsv(widget.existingTransactions),
                    ),
                    icon: const Icon(Icons.table_chart_outlined),
                    label: const Text('Export CSV'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showExportPreview(
                      'PDF Report',
                      _service.exportPdfReport(widget.existingTransactions),
                    ),
                    icon: const Icon(Icons.picture_as_pdf_outlined),
                    label: const Text('Export PDF'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
