import '../models/toll_transaction.dart';

enum DuplicateReviewStatus { pending, dismissed, disputed }

class DuplicateFlag {
  const DuplicateFlag({
    required this.primary,
    required this.duplicate,
    required this.reason,
    this.status = DuplicateReviewStatus.pending,
  });

  final TollTransaction primary;
  final TollTransaction duplicate;
  final String reason;
  final DuplicateReviewStatus status;

  DuplicateFlag copyWith({DuplicateReviewStatus? status}) {
    return DuplicateFlag(
      primary: primary,
      duplicate: duplicate,
      reason: reason,
      status: status ?? this.status,
    );
  }
}

/// Detects duplicate toll deductions by comparing transaction reference,
/// vehicle registration, amount, toll plaza, and transaction time.
class DuplicateDetectorService {
  List<DuplicateFlag> detect(List<TollTransaction> transactions) {
    final tolls = transactions.where((t) => !t.isCredit).toList();
    final flags = <DuplicateFlag>[];

    for (var i = 0; i < tolls.length; i++) {
      for (var j = i + 1; j < tolls.length; j++) {
        final a = tolls[i];
        final b = tolls[j];

        if (a.id == b.id) {
          flags.add(DuplicateFlag(
            primary: a,
            duplicate: b,
            reason: 'Matching transaction reference (${a.id})',
          ));
          continue;
        }

        final sameVehicle = a.vehicleReg.toUpperCase() == b.vehicleReg.toUpperCase();
        final samePlaza = a.plaza.toLowerCase() == b.plaza.toLowerCase();
        final sameAmount = a.amount == b.amount;
        final sameDate = a.date == b.date;
        final sameTime = a.time == b.time;

        if (sameVehicle && samePlaza && sameAmount && sameDate && sameTime) {
          flags.add(DuplicateFlag(
            primary: a,
            duplicate: b,
            reason: 'Same vehicle, toll plaza, amount, and transaction time',
          ));
        } else if (sameVehicle && samePlaza && sameAmount && sameDate) {
          flags.add(DuplicateFlag(
            primary: a,
            duplicate: b,
            reason: 'Same vehicle, toll plaza, and amount on ${a.date}',
          ));
        }
      }
    }

    return flags;
  }
}
