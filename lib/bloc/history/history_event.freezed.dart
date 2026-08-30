// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$HistoryEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String description) entryAdded,
    required TResult Function() cleared,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String description)? entryAdded,
    TResult? Function()? cleared,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String description)? entryAdded,
    TResult Function()? cleared,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HistoryEntryAdded value) entryAdded,
    required TResult Function(HistoryCleared value) cleared,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HistoryEntryAdded value)? entryAdded,
    TResult? Function(HistoryCleared value)? cleared,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HistoryEntryAdded value)? entryAdded,
    TResult Function(HistoryCleared value)? cleared,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HistoryEventCopyWith<$Res> {
  factory $HistoryEventCopyWith(
    HistoryEvent value,
    $Res Function(HistoryEvent) then,
  ) = _$HistoryEventCopyWithImpl<$Res, HistoryEvent>;
}

/// @nodoc
class _$HistoryEventCopyWithImpl<$Res, $Val extends HistoryEvent>
    implements $HistoryEventCopyWith<$Res> {
  _$HistoryEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HistoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$HistoryEntryAddedImplCopyWith<$Res> {
  factory _$$HistoryEntryAddedImplCopyWith(
    _$HistoryEntryAddedImpl value,
    $Res Function(_$HistoryEntryAddedImpl) then,
  ) = __$$HistoryEntryAddedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String description});
}

/// @nodoc
class __$$HistoryEntryAddedImplCopyWithImpl<$Res>
    extends _$HistoryEventCopyWithImpl<$Res, _$HistoryEntryAddedImpl>
    implements _$$HistoryEntryAddedImplCopyWith<$Res> {
  __$$HistoryEntryAddedImplCopyWithImpl(
    _$HistoryEntryAddedImpl _value,
    $Res Function(_$HistoryEntryAddedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? description = null}) {
    return _then(
      _$HistoryEntryAddedImpl(
        null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$HistoryEntryAddedImpl implements HistoryEntryAdded {
  const _$HistoryEntryAddedImpl(this.description);

  @override
  final String description;

  @override
  String toString() {
    return 'HistoryEvent.entryAdded(description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HistoryEntryAddedImpl &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(runtimeType, description);

  /// Create a copy of HistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HistoryEntryAddedImplCopyWith<_$HistoryEntryAddedImpl> get copyWith =>
      __$$HistoryEntryAddedImplCopyWithImpl<_$HistoryEntryAddedImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String description) entryAdded,
    required TResult Function() cleared,
  }) {
    return entryAdded(description);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String description)? entryAdded,
    TResult? Function()? cleared,
  }) {
    return entryAdded?.call(description);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String description)? entryAdded,
    TResult Function()? cleared,
    required TResult orElse(),
  }) {
    if (entryAdded != null) {
      return entryAdded(description);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HistoryEntryAdded value) entryAdded,
    required TResult Function(HistoryCleared value) cleared,
  }) {
    return entryAdded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HistoryEntryAdded value)? entryAdded,
    TResult? Function(HistoryCleared value)? cleared,
  }) {
    return entryAdded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HistoryEntryAdded value)? entryAdded,
    TResult Function(HistoryCleared value)? cleared,
    required TResult orElse(),
  }) {
    if (entryAdded != null) {
      return entryAdded(this);
    }
    return orElse();
  }
}

abstract class HistoryEntryAdded implements HistoryEvent {
  const factory HistoryEntryAdded(final String description) =
      _$HistoryEntryAddedImpl;

  String get description;

  /// Create a copy of HistoryEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HistoryEntryAddedImplCopyWith<_$HistoryEntryAddedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$HistoryClearedImplCopyWith<$Res> {
  factory _$$HistoryClearedImplCopyWith(
    _$HistoryClearedImpl value,
    $Res Function(_$HistoryClearedImpl) then,
  ) = __$$HistoryClearedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$HistoryClearedImplCopyWithImpl<$Res>
    extends _$HistoryEventCopyWithImpl<$Res, _$HistoryClearedImpl>
    implements _$$HistoryClearedImplCopyWith<$Res> {
  __$$HistoryClearedImplCopyWithImpl(
    _$HistoryClearedImpl _value,
    $Res Function(_$HistoryClearedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HistoryEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$HistoryClearedImpl implements HistoryCleared {
  const _$HistoryClearedImpl();

  @override
  String toString() {
    return 'HistoryEvent.cleared()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$HistoryClearedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String description) entryAdded,
    required TResult Function() cleared,
  }) {
    return cleared();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String description)? entryAdded,
    TResult? Function()? cleared,
  }) {
    return cleared?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String description)? entryAdded,
    TResult Function()? cleared,
    required TResult orElse(),
  }) {
    if (cleared != null) {
      return cleared();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(HistoryEntryAdded value) entryAdded,
    required TResult Function(HistoryCleared value) cleared,
  }) {
    return cleared(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(HistoryEntryAdded value)? entryAdded,
    TResult? Function(HistoryCleared value)? cleared,
  }) {
    return cleared?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(HistoryEntryAdded value)? entryAdded,
    TResult Function(HistoryCleared value)? cleared,
    required TResult orElse(),
  }) {
    if (cleared != null) {
      return cleared(this);
    }
    return orElse();
  }
}

abstract class HistoryCleared implements HistoryEvent {
  const factory HistoryCleared() = _$HistoryClearedImpl;
}
