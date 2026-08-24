import 'package:flutter_clean_architecture/core/error/failure.dart';
import 'package:flutter_clean_architecture/feature/history/data/datasource/history_local_datasource.dart';
import 'package:flutter_clean_architecture/feature/history/data/datasource/history_remote_datasource.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:flutter_clean_architecture/feature/history/domain/mappers/history_mapper.dart';
import 'package:flutter_clean_architecture/feature/history/domain/repositories/charging_history_repository.dart';
import 'package:fpdart/src/either.dart';

class ChargingHistoryRepositoryImpl implements ChargingHistoryRepository {
  final HistoryLocalDatasource _local;
  final HistoryRemoteDataSource _remote;
  final HistoryMapper _mapper;

  ChargingHistoryRepositoryImpl(this._local, this._remote, this._mapper);

  @override
  Future<void> clearCache() async {
    await _local.clearHistory();
  }

  @override
  Future<Either<Failure, List<ChargingHistoryEntity>>> getHistory() async {
    try {
      final dtos = await _remote.getHistory();
      final entities = _mapper.toEntityList(dtos);
      await _local.cacheHistory(dtos);
      return Right(entities);
    } catch (e) {
      return Left(ServerFailure('Ошибка загрузки истории: ${e}'));
    }
  }

  @override
  Future<Either<Failure, List<ChargingHistoryEntity>>>
  getHistoryWithCache() async {
    try {
      final dtos = await _local.getCachedHistory();
      if (dtos.isEmpty) {
        return await getHistory();
      }
      final entities = _mapper.toEntityList(dtos);

      return Right(entities);
    } catch (e) {
      return Left(CacheFailure('Ошибка загрузки из кэша: ${e}'));
    }
  }
}
