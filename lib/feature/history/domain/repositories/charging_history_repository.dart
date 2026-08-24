import 'package:flutter_clean_architecture/core/error/failure.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class ChargingHistoryRepository {
  Future<Either<Failure, List<ChargingHistoryEntity>>> getHistory();

  Future<Either<Failure, List<ChargingHistoryEntity>>> getHistoryWithCache();

  Future<void> clearCache();
}
