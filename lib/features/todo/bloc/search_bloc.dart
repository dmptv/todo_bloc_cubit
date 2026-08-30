import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';

import 'search_event.dart';

/// Debounces rapid typing before emitting — the kind of event transformer
/// a Cubit would need a manual Timer to replicate.
EventTransformer<E> _debounce<E>(Duration duration) {
  return (events, mapper) => events.debounce(duration).asyncExpand(mapper);
}

/// State is just the current (debounced) query string.
class SearchBloc extends Bloc<SearchEvent, String> {
  SearchBloc() : super('') {
    on<SearchQueryChanged>(
      (event, emit) => emit(event.query),
      transformer: _debounce(const Duration(milliseconds: 300)),
    );
  }
}
