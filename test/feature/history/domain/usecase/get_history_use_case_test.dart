import 'package:flutter_clean_architecture/core/error/failure.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:flutter_clean_architecture/feature/history/domain/repositories/charging_history_repository.dart';
import 'package:flutter_clean_architecture/feature/history/domain/usecase/get_history_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

// ========== 1. МОК РЕПОЗИТОРИЯ ==========
class MockChargingHistoryRepository extends Mock
    implements ChargingHistoryRepository {}

// ========== 2. ФАБРИКА ДЛЯ ТЕСТОВЫХ ДАННЫХ ==========
class TestData {
  static const tId = '1';
  static const tStationName = 'Station A';
  static final tStartTime = DateTime(2025, 8, 3, 10, 0);
  static final tEndTime = DateTime(2025, 8, 3, 10, 30);
  static const tEnergyUsed = 10.5;
  static const tCost = 500.0;

  static final tHistory = [
    ChargingHistoryEntity(
      id: tId,
      stationName: tStationName,
      startTime: tStartTime,
      energyUsed: tEnergyUsed,
      cost: tCost,
    ),
  ];

  static final tFailure = ServerFailure('Ошибка сервера');
}

// ========== 3. ТЕСТЫ ==========

void main() {
  late MockChargingHistoryRepository mockRepository;
  late GetHistoryUseCase useCase;

  // Выполняется перед каждым тестом
  setUp(() {
    mockRepository = MockChargingHistoryRepository();
    useCase = GetHistoryUseCase(mockRepository);
  });

  group('GetHistoryUseCase', () {
    // ====== ТЕСТ 1: Успешная загрузка ======
    test('✅ should return history when repository returns Right', () async {
      // Arrange (подготовка)
      when(
        () => mockRepository.getHistoryWithCache(),
      ).thenAnswer((_) async => Right(TestData.tHistory));

      // Act (действие)
      final result = await useCase();

      // Assert (проверка)
      expect(result.isRight, true);
      expect(result.getOrElse((failure) => []), TestData.tHistory);
      verify(() => mockRepository.getHistoryWithCache()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });
    // ====== ТЕСТ 2: Ошибка ======
    test('❌ should return failure when repository returns Left', () async {
      //Arrange
      when(
        () => mockRepository.getHistoryWithCache(),
      ).thenAnswer((_) async => Left(TestData.tFailure));

      //Act (действие)
      final result = await useCase();

      // Assert
      expect(result.isLeft(), true);
      expect(result.fold((l) => l, (r) => null), TestData.tFailure);
      verify(() => mockRepository.getHistoryWithCache()).called(1);
    });

    // ====== ТЕСТ 3: Принудительное обновление ======
    test('🔄 should clear cache when forceRefresh is true', () async {
      // Arrange
      when(() => mockRepository.clearCache()).thenAnswer((_) => Future.value());
      when(
        () => mockRepository.getHistoryWithCache(),
      ).thenAnswer((_) async => Right(TestData.tHistory));

      // Act — передаём forceRefresh: true
      final result = await useCase(forceRefresh: true);

      // Assert
      expect(result.isRight(), true);
      verify(() => mockRepository.clearCache()).called(1);
      verify(() => mockRepository.getHistoryWithCache()).called(1);
    });

    // ====== ТЕСТ 4: Пустая история ======
    test(
      '📭 should return empty list when repository returns empty list',
      () async {
        //Arrange
        when(
          () => mockRepository.getHistoryWithCache(),
        ).thenAnswer((_) async => const Right([]));

        //Act
        final result = await useCase();

        //Assert
        expect(result.isRight, true);
        expect(result.getOrElse((success)=>[]), isEmpty);
        verify(()=>mockRepository.getHistoryWithCache()).called(1);

      },
    );
  });
}
