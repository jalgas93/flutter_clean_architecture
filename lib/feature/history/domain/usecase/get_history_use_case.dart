import 'package:flutter_clean_architecture/core/error/failure.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:flutter_clean_architecture/feature/history/domain/repositories/charging_history_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetHistoryUseCase {
  final ChargingHistoryRepository _repository;

  GetHistoryUseCase(this._repository);

  Future<Either<Failure, List<ChargingHistoryEntity>>> call({
    bool forceRefresh = false,
  }) async {
    if (forceRefresh) {
      await _repository.clearCache();
    }
    return _repository.getHistoryWithCache();
  }
}
