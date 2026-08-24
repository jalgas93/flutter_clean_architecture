part of 'history_bloc.dart';

@freezed
sealed class HistoryEvent with _$HistoryEvent {
  const factory HistoryEvent.load({@Default(false) bool forceRefresh}) = _Load;
  const factory HistoryEvent.retry() = _Retry;
}
