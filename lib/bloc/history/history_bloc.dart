import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../models/history_entry.dart';
import 'history_event.dart';
import 'history_state.dart';

/// Event-sourced log: every mutation elsewhere in the app arrives here as an
/// event, so we keep a full, ordered audit trail instead of just the latest
/// state (which is all a Cubit would give us).
class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc() : super(const HistoryState()) {
    on<HistoryEvent>((event, emit) {
      switch (event) {
        case HistoryEntryAdded(:final description):
          final entry = HistoryEntry(
            id: _uuid.v4(),
            description: description,
            timestamp: DateTime.now(),
          );
          emit(state.copyWith(entries: [entry, ...state.entries]));
        case HistoryCleared():
          emit(const HistoryState());
      }
    });
  }

  final _uuid = const Uuid();
}
