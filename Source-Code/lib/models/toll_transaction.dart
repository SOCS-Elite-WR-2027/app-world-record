class TollTransaction {
  const TollTransaction({
    required this.id,
    required this.plaza,
    required this.location,
    required this.amount,
    required this.date,
    required this.time,
    required this.vehicleReg,
    required this.vehicleClass,
    required this.isCredit,
    required this.status,
    required this.fastagId,
    required this.paymentMode,
  });

  final String id;
  final String plaza;
  final String location;
  final double amount;
  final String date;
  final String time;
  final String vehicleReg;
  final String vehicleClass;
  final bool isCredit;
  final String status;
  final String fastagId;
  final String paymentMode;

  String get formattedAmount =>
      '${isCredit ? '+' : '-'}₹${amount.toStringAsFixed(0)}';
}
