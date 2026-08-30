import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/history_entry.dart';

part 'history_state.freezed.dart';

@freezed
class HistoryState with _$HistoryState {
  const factory HistoryState({
    @Default(<HistoryEntry>[]) List<HistoryEntry> entries,
  }) = _HistoryState;
}
