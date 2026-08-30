import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_entry.freezed.dart';

@freezed
class HistoryEntry with _$HistoryEntry {
  const factory HistoryEntry({
    required String id,
    required String description,
    required DateTime timestamp,
  }) = _HistoryEntry;
}
