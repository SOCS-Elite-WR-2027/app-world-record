class Vehicle {
  const Vehicle({
    required this.id,
    required this.registrationNumber,
    required this.vehicleClass,
    required this.modelName,
    required this.fastagId,
    required this.issuerBank,
    this.isPrimary = false,
  });

  final String id;
  final String registrationNumber;
  final String vehicleClass;
  final String modelName;
  final String fastagId;
  final String issuerBank;
  final bool isPrimary;

  Vehicle copyWith({
    String? id,
    String? registrationNumber,
    String? vehicleClass,
    String? modelName,
    String? fastagId,
    String? issuerBank,
    bool? isPrimary,
  }) {
    return Vehicle(
      id: id ?? this.id,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      vehicleClass: vehicleClass ?? this.vehicleClass,
      modelName: modelName ?? this.modelName,
      fastagId: fastagId ?? this.fastagId,
      issuerBank: issuerBank ?? this.issuerBank,
      isPrimary: isPrimary ?? this.isPrimary,
    );
  }
}
