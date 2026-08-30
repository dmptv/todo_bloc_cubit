import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_event.freezed.dart';

/// Union type: every case the BLoC can react to, expressed as one type
/// instead of a class hierarchy checked with `is`.
@freezed
sealed class HistoryEvent with _$HistoryEvent {
  const factory HistoryEvent.entryAdded(String description) =
      HistoryEntryAdded;
  const factory HistoryEvent.cleared() = HistoryCleared;
}
