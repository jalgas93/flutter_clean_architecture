import 'dart:async';
import 'dart:convert';

import 'package:flutter_clean_architecture/feature/history/data/dtos/charging_history_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class HistoryLocalDatasource {
  Future<void> cacheHistory(List<ChargingHistoryDto> history);

  Future<List<ChargingHistoryDto>> getCachedHistory();

  Future<void> clearHistory();
}

class HistoryLocalDatasourceImpl implements HistoryLocalDatasource {
  final SharedPreferences _prefs;

  HistoryLocalDatasourceImpl(this._prefs);

  static const String _cacheKey = 'charging_history';

  @override
  Future<void> cacheHistory(List<ChargingHistoryDto> history) async {
    final json = history.map((dto) => dto.toJson()).toList();
    final jsonString = jsonEncode(json);
    await _prefs.setString(_cacheKey, jsonString);
  }

  @override
  Future<List<ChargingHistoryDto>> getCachedHistory() async {
    final jsonString = _prefs.getString(_cacheKey);
    if (jsonString == null) return [];
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((json) => ChargingHistoryDto.fromJson(json)).toList();
  }

  @override
  Future<void> clearHistory() async {
    await _prefs.remove(_cacheKey);
  }
}
