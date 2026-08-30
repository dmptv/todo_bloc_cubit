import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/city_time.dart';

part 'world_clock_state.freezed.dart';

@freezed
sealed class WorldClockState with _$WorldClockState {
  const factory WorldClockState.initial() = WorldClockInitial;
  const factory WorldClockState.loading() = WorldClockLoading;
  const factory WorldClockState.loaded(List<CityTime> times) =
      WorldClockLoaded;
  const factory WorldClockState.failure(String message) = WorldClockFailure;
}
