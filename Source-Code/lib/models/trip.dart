enum TripStatus { active, completed }

class Trip {
  const Trip({
    required this.id,
    required this.origin,
    required this.destination,
    required this.vehicleReg,
    required this.vehicleClass,
    required this.date,
    required this.distanceKm,
    required this.tollsCount,
    required this.tollExpense,
    required this.status,
  });

  final String id;
  final String origin;
  final String destination;
  final String vehicleReg;
  final String vehicleClass;
  final String date;
  final int distanceKm;
  final int tollsCount;
  final double tollExpense;
  final TripStatus status;

  String get routeLabel => '$origin → $destination';
  bool get isActive => status == TripStatus.active;

  Trip copyWith({TripStatus? status}) {
    return Trip(
      id: id,
      origin: origin,
      destination: destination,
      vehicleReg: vehicleReg,
      vehicleClass: vehicleClass,
      date: date,
      distanceKm: distanceKm,
      tollsCount: tollsCount,
      tollExpense: tollExpense,
      status: status ?? this.status,
    );
  }
}
