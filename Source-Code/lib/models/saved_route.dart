class SavedRoute {
  const SavedRoute({
    required this.id,
    required this.source,
    required this.destination,
    required this.distanceKm,
    required this.vehicleReg,
    required this.vehicleClass,
    required this.tollExpense,
    required this.altTollExpense,
    required this.lastUsed,
    required this.usageCount,
  });

  final String id;
  final String source;
  final String destination;
  final int distanceKm;
  final String vehicleReg;
  final String vehicleClass;
  final double tollExpense;
  final double altTollExpense;
  final String lastUsed;
  final int usageCount;

  String get routeLabel => '$source → $destination';
  double get savings => altTollExpense - tollExpense;
}
