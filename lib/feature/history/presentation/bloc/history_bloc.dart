import 'package:bloc/bloc.dart';
import 'package:flutter_clean_architecture/feature/history/domain/entities/charging_history_entity.dart';
import 'package:flutter_clean_architecture/feature/history/domain/usecase/get_history_use_case.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_event.dart';

part 'history_state.dart';

part 'history_bloc.freezed.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final GetHistoryUseCase _getHistoryUseCase;

  HistoryBloc({required GetHistoryUseCase getHistoryUseCase})
    : _getHistoryUseCase = getHistoryUseCase,
      super(const HistoryState.initial()) {
    on<_Load>(_onLoad);
    on<_Retry>(_onRetry);
  }

  Future<void> _onLoad(_Load event, Emitter<HistoryState> emit) async {
    emit(const HistoryState.loading());
    final result = await _getHistoryUseCase(forceRefresh: event.forceRefresh);
    result.fold(
      (failure) => emit(HistoryState.error(message: failure.message)),
      (history) {
        if (history.isEmpty) {
          emit(const HistoryState.empty());
        } else {
          emit(HistoryState.loaded(history: history));
        }
      },
    );
  }

  Future<void> _onRetry(_Retry event, Emitter<HistoryState> emit) async {
    add(const HistoryEvent.load());
  }
}
