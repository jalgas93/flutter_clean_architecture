import 'package:flutter_clean_architecture/feature/history/data/datasource/history_local_datasource.dart';
import 'package:flutter_clean_architecture/feature/history/data/datasource/history_remote_datasource.dart';
import 'package:flutter_clean_architecture/feature/history/data/dtos/charging_history_dto.dart';
import 'package:flutter_clean_architecture/feature/history/data/mappers/history_mapper_impl.dart';
import 'package:flutter_clean_architecture/feature/history/data/repositories/charging_history_repository_impl.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:flutter_clean_architecture/feature/history/domain/mappers/history_mapper.dart';
import 'package:flutter_clean_architecture/feature/history/domain/repositories/charging_history_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockRemoteDataSource extends Mock implements HistoryRemoteDataSource {}

class MockLocalDataSource extends Mock implements HistoryLocalDatasource {}

void main() {
  late MockRemoteDataSource mockRemote;
  late MockLocalDataSource mockLocal;
  late HistoryMapper mapper;
  late ChargingHistoryRepositoryImpl repository;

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

  setUp(() {
    mockRemote = MockRemoteDataSource();
    mockLocal = MockLocalDataSource();
    mapper = HistoryMapperImpl();
    repository = ChargingHistoryRepositoryImpl(mockLocal, mockRemote, mapper);
  });

  group('ChargingRepositoryImple', () {
    // ====== ТЕСТ 1: Успешная загрузка с удалённого источника ======
    test('✅ should get history from remote and cache it', () async {
      //Arrange
      when(() => mockRemote.getHistory()).thenAnswer((_) async => [tDto]);
      when(
        () => mockLocal.cacheHistory(any()),
      ).thenAnswer((_) async => Future.value());

      //Act
      final result = await repository.getHistory();

      //Assert
      expect(result.isRight(), true);
      expect(result.getOrElse((data) => []), [tEntity]);
      verify(() => mockRemote.getHistory()).called(1);
      verify(() => mockLocal.cacheHistory(any())).called(1);
    });

    // ====== ТЕСТ 2: Ошибка удалённого источника ======
    test('❌ should return failure when remote fails', () async {
      //Arrange
      when(() => mockRemote.getHistory()).thenThrow(Exception('Network error'));

      //Act
      final result = await repository.getHistory();

      // Assert
      expect(result.isLeft(), true);
      verify(() => mockRemote.getHistory()).called(1);
      verifyNever(() => mockLocal.cacheHistory(any())).called(1);
    });

    // ====== ТЕСТ 3: Загрузка из кэша ======
    test('📦 should get history from cache when available', () async {
      //Arrange
      when(() => mockLocal.getCachedHistory()).thenAnswer((_) async => [tDto]);

      //Act
      final result = await repository.getHistoryWithCache();

      //Assert
      expect(result.isRight(), true);
      expect(result.getOrElse((data) => []), [tEntity]);
      verify(() => mockLocal.getCachedHistory()).called(1);
      verifyNever(() => mockRemote.getHistory());
    });

    // ====== ТЕСТ 4: Кэш пуст — идём в сеть ======
    test('🌐 should fetch from remote when cache is empty', () async {
      //Arrange
      when(() => mockLocal.getCachedHistory()).thenAnswer((_) async => []);
      when(() => mockRemote.getHistory()).thenAnswer((_) async => [tDto]);
      when(
        () => mockLocal.cacheHistory(any()),
      ).thenAnswer((_) async => Future.value());

      //Act
      final result = await repository.getHistory();

      //Assert
      expect(result.isRight(), true);
      expect(result.getOrElse((data) => []), [tEntity]);
      verify(() => mockLocal.getCachedHistory()).called(1);
      verify(() => mockRemote.getHistory()).called(1);
      verify(() => mockLocal.getCachedHistory()).called(1);
    });

    // ====== ТЕСТ 5: Очистка кэша ======
    test('🧹 should clear cache', () async {
      //Arrange
      when(
        () => mockLocal.clearHistory(),
      ).thenAnswer((_) async => Future.value());

      //Act
      await repository.clearCache();

      //Assert
      verify(() => mockLocal.clearHistory()).called(1);
    });
  });
}
