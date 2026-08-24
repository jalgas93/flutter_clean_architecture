import 'package:flutter_clean_architecture/feature/history/data/dtos/charging_history_dto.dart';
import 'package:flutter_clean_architecture/feature/history/data/mappers/history_mapper_impl.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:flutter_clean_architecture/feature/history/domain/mappers/history_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late HistoryMapper mapper;

  setUp(() {
    mapper = HistoryMapperImpl();
  });

  final tDto = ChargingHistoryDto(
    id: '1',
    stationName: 'Station A',
    startTime: DateTime(2026, 08, 03, 10, 0),
    endTime: DateTime(2026, 08, 03, 10, 30),
    energyUsed: 10.5,
    cost: 500.0,
  );

  final tEntity = ChargingHistoryEntity(
    id: '1',
    stationName: 'Station A',
    startTime: DateTime(2026, 08, 03, 10, 0),
    endTime: DateTime(2026, 08, 03, 10, 30),
    energyUsed: 10.5,
    cost: 500.0,
  );

  group('HistoryMapperImpl', () {
    test('✅ should map DTO to Entity correctly', () async {
      //Act
      final result = mapper.toEntity(tDto);

      //Assert
      expect(result, tEntity);
      expect(result.id, tEntity.id);
      expect(result.stationName, tEntity.stationName);
      expect(result.startTime, tEntity.startTime);
      expect(result.endTime, tEntity.endTime);
      expect(result.energyUsed, tEntity.energyUsed);
      expect(result.cost, tEntity.cost);
    });

    test('✅ should map DTO list to Entity list correctly', () async {
      //Arrange
      final dtos = [tDto, tDto];

      //Act
      final response = mapper.toEntityList(dtos);

      //Assert
      expect(response.length, 2);
      expect(response[0], tEntity);
      expect(response[1], tEntity);
    });

    test('✅ should return empty list when DTO list is empty', () {
      //Arrange
      final dtos = <ChargingHistoryDto>[];

      //Act
      final result = mapper.toEntityList(dtos);

      //Assert
      expect(result, isEmpty);
    });
  });
}
