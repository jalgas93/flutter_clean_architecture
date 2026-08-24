part of 'history_bloc.dart';

@freezed
sealed class HistoryState with _$HistoryState {
  const factory HistoryState.initial() = _Initial;

  const factory HistoryState.loading() = _Loading;

  const factory HistoryState.loaded({required List<ChargingHistoryEntity> history}) = _Loaded;

  const factory HistoryState.error({required String message}) = _Error;

  const factory HistoryState.empty() = _Empty;
}
