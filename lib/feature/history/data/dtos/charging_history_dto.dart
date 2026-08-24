import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'charging_history_dto.freezed.dart';

part 'charging_history_dto.g.dart';

@freezed
abstract class ChargingHistoryDto with _$ChargingHistoryDto {
  const factory ChargingHistoryDto({
    required String id,
    required String stationName,
    required DateTime startTime,
    required double energyUsed, required double cost, DateTime? endTime
  }) = _ChargingHistoryDto;


  factory ChargingHistoryDto.fromJson(Map<String, dynamic> json)=>
      _$ChargingHistoryDtoFromJson(json);
}
