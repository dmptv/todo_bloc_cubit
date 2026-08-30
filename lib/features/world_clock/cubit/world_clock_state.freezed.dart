// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'world_clock_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$WorldClockState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<CityTime> times) loaded,
    required TResult Function(String message) failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<CityTime> times)? loaded,
    TResult? Function(String message)? failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<CityTime> times)? loaded,
    TResult Function(String message)? failure,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WorldClockInitial value) initial,
    required TResult Function(WorldClockLoading value) loading,
    required TResult Function(WorldClockLoaded value) loaded,
    required TResult Function(WorldClockFailure value) failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WorldClockInitial value)? initial,
    TResult? Function(WorldClockLoading value)? loading,
    TResult? Function(WorldClockLoaded value)? loaded,
    TResult? Function(WorldClockFailure value)? failure,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WorldClockInitial value)? initial,
    TResult Function(WorldClockLoading value)? loading,
    TResult Function(WorldClockLoaded value)? loaded,
    TResult Function(WorldClockFailure value)? failure,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorldClockStateCopyWith<$Res> {
  factory $WorldClockStateCopyWith(
    WorldClockState value,
    $Res Function(WorldClockState) then,
  ) = _$WorldClockStateCopyWithImpl<$Res, WorldClockState>;
}

/// @nodoc
class _$WorldClockStateCopyWithImpl<$Res, $Val extends WorldClockState>
    implements $WorldClockStateCopyWith<$Res> {
  _$WorldClockStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$WorldClockInitialImplCopyWith<$Res> {
  factory _$$WorldClockInitialImplCopyWith(
    _$WorldClockInitialImpl value,
    $Res Function(_$WorldClockInitialImpl) then,
  ) = __$$WorldClockInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WorldClockInitialImplCopyWithImpl<$Res>
    extends _$WorldClockStateCopyWithImpl<$Res, _$WorldClockInitialImpl>
    implements _$$WorldClockInitialImplCopyWith<$Res> {
  __$$WorldClockInitialImplCopyWithImpl(
    _$WorldClockInitialImpl _value,
    $Res Function(_$WorldClockInitialImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$WorldClockInitialImpl implements WorldClockInitial {
  const _$WorldClockInitialImpl();

  @override
  String toString() {
    return 'WorldClockState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$WorldClockInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<CityTime> times) loaded,
    required TResult Function(String message) failure,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<CityTime> times)? loaded,
    TResult? Function(String message)? failure,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<CityTime> times)? loaded,
    TResult Function(String message)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WorldClockInitial value) initial,
    required TResult Function(WorldClockLoading value) loading,
    required TResult Function(WorldClockLoaded value) loaded,
    required TResult Function(WorldClockFailure value) failure,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WorldClockInitial value)? initial,
    TResult? Function(WorldClockLoading value)? loading,
    TResult? Function(WorldClockLoaded value)? loaded,
    TResult? Function(WorldClockFailure value)? failure,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WorldClockInitial value)? initial,
    TResult Function(WorldClockLoading value)? loading,
    TResult Function(WorldClockLoaded value)? loaded,
    TResult Function(WorldClockFailure value)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class WorldClockInitial implements WorldClockState {
  const factory WorldClockInitial() = _$WorldClockInitialImpl;
}

/// @nodoc
abstract class _$$WorldClockLoadingImplCopyWith<$Res> {
  factory _$$WorldClockLoadingImplCopyWith(
    _$WorldClockLoadingImpl value,
    $Res Function(_$WorldClockLoadingImpl) then,
  ) = __$$WorldClockLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$WorldClockLoadingImplCopyWithImpl<$Res>
    extends _$WorldClockStateCopyWithImpl<$Res, _$WorldClockLoadingImpl>
    implements _$$WorldClockLoadingImplCopyWith<$Res> {
  __$$WorldClockLoadingImplCopyWithImpl(
    _$WorldClockLoadingImpl _value,
    $Res Function(_$WorldClockLoadingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$WorldClockLoadingImpl implements WorldClockLoading {
  const _$WorldClockLoadingImpl();

  @override
  String toString() {
    return 'WorldClockState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$WorldClockLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<CityTime> times) loaded,
    required TResult Function(String message) failure,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<CityTime> times)? loaded,
    TResult? Function(String message)? failure,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<CityTime> times)? loaded,
    TResult Function(String message)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WorldClockInitial value) initial,
    required TResult Function(WorldClockLoading value) loading,
    required TResult Function(WorldClockLoaded value) loaded,
    required TResult Function(WorldClockFailure value) failure,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WorldClockInitial value)? initial,
    TResult? Function(WorldClockLoading value)? loading,
    TResult? Function(WorldClockLoaded value)? loaded,
    TResult? Function(WorldClockFailure value)? failure,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WorldClockInitial value)? initial,
    TResult Function(WorldClockLoading value)? loading,
    TResult Function(WorldClockLoaded value)? loaded,
    TResult Function(WorldClockFailure value)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class WorldClockLoading implements WorldClockState {
  const factory WorldClockLoading() = _$WorldClockLoadingImpl;
}

/// @nodoc
abstract class _$$WorldClockLoadedImplCopyWith<$Res> {
  factory _$$WorldClockLoadedImplCopyWith(
    _$WorldClockLoadedImpl value,
    $Res Function(_$WorldClockLoadedImpl) then,
  ) = __$$WorldClockLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<CityTime> times});
}

/// @nodoc
class __$$WorldClockLoadedImplCopyWithImpl<$Res>
    extends _$WorldClockStateCopyWithImpl<$Res, _$WorldClockLoadedImpl>
    implements _$$WorldClockLoadedImplCopyWith<$Res> {
  __$$WorldClockLoadedImplCopyWithImpl(
    _$WorldClockLoadedImpl _value,
    $Res Function(_$WorldClockLoadedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? times = null}) {
    return _then(
      _$WorldClockLoadedImpl(
        null == times
            ? _value._times
            : times // ignore: cast_nullable_to_non_nullable
                  as List<CityTime>,
      ),
    );
  }
}

/// @nodoc

class _$WorldClockLoadedImpl implements WorldClockLoaded {
  const _$WorldClockLoadedImpl(final List<CityTime> times) : _times = times;

  final List<CityTime> _times;
  @override
  List<CityTime> get times {
    if (_times is EqualUnmodifiableListView) return _times;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_times);
  }

  @override
  String toString() {
    return 'WorldClockState.loaded(times: $times)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorldClockLoadedImpl &&
            const DeepCollectionEquality().equals(other._times, _times));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_times));

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorldClockLoadedImplCopyWith<_$WorldClockLoadedImpl> get copyWith =>
      __$$WorldClockLoadedImplCopyWithImpl<_$WorldClockLoadedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<CityTime> times) loaded,
    required TResult Function(String message) failure,
  }) {
    return loaded(times);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<CityTime> times)? loaded,
    TResult? Function(String message)? failure,
  }) {
    return loaded?.call(times);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<CityTime> times)? loaded,
    TResult Function(String message)? failure,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(times);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WorldClockInitial value) initial,
    required TResult Function(WorldClockLoading value) loading,
    required TResult Function(WorldClockLoaded value) loaded,
    required TResult Function(WorldClockFailure value) failure,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WorldClockInitial value)? initial,
    TResult? Function(WorldClockLoading value)? loading,
    TResult? Function(WorldClockLoaded value)? loaded,
    TResult? Function(WorldClockFailure value)? failure,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WorldClockInitial value)? initial,
    TResult Function(WorldClockLoading value)? loading,
    TResult Function(WorldClockLoaded value)? loaded,
    TResult Function(WorldClockFailure value)? failure,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class WorldClockLoaded implements WorldClockState {
  const factory WorldClockLoaded(final List<CityTime> times) =
      _$WorldClockLoadedImpl;

  List<CityTime> get times;

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorldClockLoadedImplCopyWith<_$WorldClockLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$WorldClockFailureImplCopyWith<$Res> {
  factory _$$WorldClockFailureImplCopyWith(
    _$WorldClockFailureImpl value,
    $Res Function(_$WorldClockFailureImpl) then,
  ) = __$$WorldClockFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$WorldClockFailureImplCopyWithImpl<$Res>
    extends _$WorldClockStateCopyWithImpl<$Res, _$WorldClockFailureImpl>
    implements _$$WorldClockFailureImplCopyWith<$Res> {
  __$$WorldClockFailureImplCopyWithImpl(
    _$WorldClockFailureImpl _value,
    $Res Function(_$WorldClockFailureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      _$WorldClockFailureImpl(
        null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$WorldClockFailureImpl implements WorldClockFailure {
  const _$WorldClockFailureImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'WorldClockState.failure(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorldClockFailureImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorldClockFailureImplCopyWith<_$WorldClockFailureImpl> get copyWith =>
      __$$WorldClockFailureImplCopyWithImpl<_$WorldClockFailureImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<CityTime> times) loaded,
    required TResult Function(String message) failure,
  }) {
    return failure(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<CityTime> times)? loaded,
    TResult? Function(String message)? failure,
  }) {
    return failure?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<CityTime> times)? loaded,
    TResult Function(String message)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(WorldClockInitial value) initial,
    required TResult Function(WorldClockLoading value) loading,
    required TResult Function(WorldClockLoaded value) loaded,
    required TResult Function(WorldClockFailure value) failure,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(WorldClockInitial value)? initial,
    TResult? Function(WorldClockLoading value)? loading,
    TResult? Function(WorldClockLoaded value)? loaded,
    TResult? Function(WorldClockFailure value)? failure,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(WorldClockInitial value)? initial,
    TResult Function(WorldClockLoading value)? loading,
    TResult Function(WorldClockLoaded value)? loaded,
    TResult Function(WorldClockFailure value)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class WorldClockFailure implements WorldClockState {
  const factory WorldClockFailure(final String message) =
      _$WorldClockFailureImpl;

  String get message;

  /// Create a copy of WorldClockState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorldClockFailureImplCopyWith<_$WorldClockFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
