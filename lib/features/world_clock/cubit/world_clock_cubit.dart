import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/time_api_client.dart';
import 'world_clock_state.dart';

/// Plain-method Cubit: one action (reload), no branching event types needed.
class WorldClockCubit extends Cubit<WorldClockState> {
  WorldClockCubit(this._client) : super(const WorldClockState.initial());

  final TimeApiClient _client;

  static const _zones = {
    'New York': 'America/New_York',
    'Bangkok': 'Asia/Bangkok',
  };

  Future<void> loadTimes() async {
    emit(const WorldClockState.loading());
    try {
      final times = await Future.wait([
        for (final entry in _zones.entries)
          _client.fetchZone(label: entry.key, timeZone: entry.value),
      ]);
      emit(WorldClockState.loaded(times));
    } catch (e) {
      emit(WorldClockState.failure(e.toString()));
    }
  }
}
