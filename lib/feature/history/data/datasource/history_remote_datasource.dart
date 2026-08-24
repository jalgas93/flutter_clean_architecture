import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/feature/history/data/dtos/charging_history_dto.dart';

abstract class HistoryRemoteDataSource {
  Future<List<ChargingHistoryDto>> getHistory();
}

class HistoryRemoteDataSourceImpl extends HistoryRemoteDataSource {
  final Dio _dio;

  HistoryRemoteDataSourceImpl(this._dio);

  @override
  Future<List<ChargingHistoryDto>> getHistory() async {
    final response = await _dio.get('/api/v1/charging/history');
    final List data = response.data['data'];
    return data.map((json) => ChargingHistoryDto.fromJson(json)).toList();
  }
}
