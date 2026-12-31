import '../models/toll_transaction.dart';
import 'duplicate_detector_service.dart';

class CsvImportResult {
  const CsvImportResult({
    required this.imported,
    required this.errors,
    required this.duplicates,
  });

  final List<TollTransaction> imported;
  final List<String> errors;
  final List<DuplicateFlag> duplicates;

  bool get hasErrors => errors.isNotEmpty;
}

/// Handles CSV transaction import with validation, duplicate checking,
/// and CSV / PDF-ready summary report generation.
class ReportService {
  static const sampleCsv = '''
id,plaza,location,amount,date,time,vehicleReg,vehicleClass,isCredit,status,fastagId,paymentMode
TXN-2026-9101,Khed Shivapur Plaza,NH-48 Pune,110,30 Dec 2026,08:20 AM,MH 12 AB 1234,Car / SUV,false,Paid via FASTag,34161FA820329A01,FASTag Wallet
TXN-2026-9081,Khalapur Toll Plaza,Mumbai-Pune Exp,240,29 Dec 2026,09:42 AM,MH 12 AB 1234,Car / SUV,false,Paid via FASTag,34161FA820329A01,FASTag Wallet
''';

  CsvImportResult importCsv(
    String rawCsv,
    List<TollTransaction> existing,
  ) {
    final lines = rawCsv
        .split(RegExp(r'\r?\n'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();

    if (lines.isEmpty) {
      return const CsvImportResult(
        imported: [],
        errors: ['CSV content is empty. Paste valid rows or load the sample CSV.'],
        duplicates: [],
      );
    }

    final imported = <TollTransaction>[];
    final errors = <String>[];
    final startIndex = lines.first.toLowerCase().startsWith('id,') ? 1 : 0;

    for (var i = startIndex; i < lines.length; i++) {
      final cols = lines[i].split(',').map((c) => c.trim()).toList();
      if (cols.length < 12) {
        errors.add('Line ${i + 1}: Expected 12 columns, found ${cols.length}.');
        continue;
      }

      final amount = double.tryParse(cols[3]);
      if (amount == null || amount < 0) {
        errors.add('Line ${i + 1}: Invalid amount "${cols[3]}".');
        continue;
      }

      final isCreditText = cols[8].toLowerCase();
      if (isCreditText != 'true' && isCreditText != 'false') {
        errors.add('Line ${i + 1}: isCredit must be true or false (got "${cols[8]}").');
        continue;
      }

      imported.add(TollTransaction(
        id: cols[0],
        plaza: cols[1],
        location: cols[2],
        amount: amount,
        date: cols[4],
        time: cols[5],
        vehicleReg: cols[6],
        vehicleClass: cols[7],
        isCredit: isCreditText == 'true',
        status: cols[9],
        fastagId: cols[10],
        paymentMode: cols[11],
      ));
    }

    final combined = [...existing, ...imported];
    final duplicates = DuplicateDetectorService().detect(combined);

    return CsvImportResult(
      imported: imported,
      errors: errors,
      duplicates: duplicates,
    );
  }

  String exportCsv(List<TollTransaction> transactions) {
    final buf = StringBuffer()
      ..writeln('id,plaza,location,amount,date,time,vehicleReg,vehicleClass,isCredit,status,fastagId,paymentMode');
    for (final tx in transactions) {
      buf.writeln([
        tx.id,
        tx.plaza,
        tx.location,
        tx.amount.toStringAsFixed(2),
        tx.date,
        tx.time,
        tx.vehicleReg,
        tx.vehicleClass,
        tx.isCredit,
        tx.status,
        tx.fastagId,
        tx.paymentMode,
      ].join(','));
    }
    return buf.toString();
  }

  String exportPdfReport(List<TollTransaction> transactions) {
    final debits = transactions
        .where((t) => !t.isCredit)
        .fold<double>(0, (sum, t) => sum + t.amount);
    final credits = transactions
        .where((t) => t.isCredit)
        .fold<double>(0, (sum, t) => sum + t.amount);

    final buf = StringBuffer()
      ..writeln('TOLLMATE FASTAG STATEMENT (PDF REPORT)')
      ..writeln('Generated: ${DateTime.now().toIso8601String().substring(0, 10)}')
      ..writeln('----------------------------------------')
      ..writeln('Total Records : ${transactions.length}')
      ..writeln('Total Debits  : ₹${debits.toStringAsFixed(2)}')
      ..writeln('Total Credits : ₹${credits.toStringAsFixed(2)}')
      ..writeln('Net Spend     : ₹${(debits - credits).toStringAsFixed(2)}')
      ..writeln('----------------------------------------');

    for (final tx in transactions) {
      buf.writeln('${tx.id} | ${tx.date} ${tx.time} | ${tx.plaza} | ${tx.vehicleReg} | ${tx.formattedAmount}');
    }
    return buf.toString();
  }
}
