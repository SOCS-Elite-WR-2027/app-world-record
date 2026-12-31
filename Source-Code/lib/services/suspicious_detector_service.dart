import '../models/toll_transaction.dart';

enum VerificationStatus { normal, needsReview, disputed }

class SuspiciousAssessment {
  const SuspiciousAssessment({
    required this.transaction,
    required this.status,
    required this.warnings,
  });

  final TollTransaction transaction;
  final VerificationStatus status;
  final List<String> warnings;

  SuspiciousAssessment copyWith({VerificationStatus? status}) {
    return SuspiciousAssessment(
      transaction: transaction,
      status: status ?? this.status,
      warnings: warnings,
    );
  }
}

/// Evaluates toll transactions for suspicious FASTag deductions and assigns
/// Normal, Needs Review, or Disputed verification statuses.
class SuspiciousDetectorService {
  List<SuspiciousAssessment> assessAll(List<TollTransaction> transactions) {
    return transactions
        .where((t) => !t.isCredit)
        .map(assess)
        .toList();
  }

  SuspiciousAssessment assess(TollTransaction tx) {
    final warnings = <String>[];

    if (tx.vehicleClass.toLowerCase().contains('car') && tx.amount > 400) {
      warnings.add('Unusually high toll amount for ${tx.vehicleClass} (₹${tx.amount.toStringAsFixed(0)}).');
    } else if (tx.amount > 700) {
      warnings.add('High-value toll deduction detected (₹${tx.amount.toStringAsFixed(0)}).');
    }

    final isLateNight = tx.time.contains('AM') &&
        (tx.time.startsWith('12:') ||
            tx.time.startsWith('01:') ||
            tx.time.startsWith('02:') ||
            tx.time.startsWith('03:') ||
            tx.time.startsWith('04:'));
    if (isLateNight) {
      warnings.add('Deduction occurred during late-night hours (${tx.time}).');
    }

    if (!tx.status.toLowerCase().contains('paid') &&
        !tx.status.toLowerCase().contains('success')) {
      warnings.add('Transaction status requires confirmation: ${tx.status}.');
    }

    return SuspiciousAssessment(
      transaction: tx,
      status: warnings.isEmpty ? VerificationStatus.normal : VerificationStatus.needsReview,
      warnings: warnings,
    );
  }
}
