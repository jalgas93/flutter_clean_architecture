class ChargingHistoryEntity {
  final String id;
  final String stationName;
  final DateTime startTime;
  final DateTime? endTime;
  final double energyUsed;
  final double cost;

  const ChargingHistoryEntity({
    required this.id,
    required this.stationName,
    required this.startTime,
    required this.energyUsed,
    required this.cost,
    this.endTime,
  });
}
