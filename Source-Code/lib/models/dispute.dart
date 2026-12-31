enum DisputeStatus { submitted, underReview, resolved, rejected }

class Dispute {
  const Dispute({
    required this.id,
    required this.transactionId,
    required this.plaza,
    required this.amount,
    required this.vehicleReg,
    required this.reason,
    required this.notes,
    required this.attachments,
    required this.createdAt,
    this.status = DisputeStatus.submitted,
  });

  final String id;
  final String transactionId;
  final String plaza;
  final double amount;
  final String vehicleReg;
  final String reason;
  final String notes;
  final List<String> attachments;
  final String createdAt;
  final DisputeStatus status;

  String get formattedAmount => '₹${amount.toStringAsFixed(0)}';

  Dispute copyWith({DisputeStatus? status}) {
    return Dispute(
      id: id,
      transactionId: transactionId,
      plaza: plaza,
      amount: amount,
      vehicleReg: vehicleReg,
      reason: reason,
      notes: notes,
      attachments: attachments,
      createdAt: createdAt,
      status: status ?? this.status,
    );
  }
}
