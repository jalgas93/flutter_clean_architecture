
import 'package:flutter_clean_architecture/feature/history/data/dtos/charging_history_dto.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';

abstract class HistoryMapper {
  ChargingHistoryEntity toEntity(ChargingHistoryDto dto);
  List<ChargingHistoryEntity> toEntityList(List<ChargingHistoryDto> dtos);
}