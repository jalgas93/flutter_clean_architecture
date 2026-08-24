import 'package:flutter_clean_architecture/feature/history/data/dtos/charging_history_dto.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:flutter_clean_architecture/feature/history/domain/mappers/history_mapper.dart';

class HistoryMapperImpl implements HistoryMapper {
  @override
  ChargingHistoryEntity toEntity(ChargingHistoryDto dto) {
    return ChargingHistoryEntity(
      id: dto.id,
      stationName: dto.stationName,
      startTime: dto.startTime,
      energyUsed: dto.energyUsed,
      cost: dto.cost,
    );
  }

  @override
  List<ChargingHistoryEntity> toEntityList(List<ChargingHistoryDto> dtos) {
    return dtos.map(toEntity).toList();
  }
}
