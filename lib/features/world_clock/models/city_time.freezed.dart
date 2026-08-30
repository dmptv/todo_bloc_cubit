// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'city_time.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$CityTime {
  String get label => throw _privateConstructorUsedError;
  String get timeZone => throw _privateConstructorUsedError;
  DateTime get dateTime => throw _privateConstructorUsedError;

  /// Create a copy of CityTime
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CityTimeCopyWith<CityTime> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CityTimeCopyWith<$Res> {
  factory $CityTimeCopyWith(CityTime value, $Res Function(CityTime) then) =
      _$CityTimeCopyWithImpl<$Res, CityTime>;
  @useResult
  $Res call({String label, String timeZone, DateTime dateTime});
}

/// @nodoc
class _$CityTimeCopyWithImpl<$Res, $Val extends CityTime>
    implements $CityTimeCopyWith<$Res> {
  _$CityTimeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CityTime
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? timeZone = null,
    Object? dateTime = null,
  }) {
    return _then(
      _value.copyWith(
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            timeZone: null == timeZone
                ? _value.timeZone
                : timeZone // ignore: cast_nullable_to_non_nullable
                      as String,
            dateTime: null == dateTime
                ? _value.dateTime
                : dateTime // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CityTimeImplCopyWith<$Res>
    implements $CityTimeCopyWith<$Res> {
  factory _$$CityTimeImplCopyWith(
    _$CityTimeImpl value,
    $Res Function(_$CityTimeImpl) then,
  ) = __$$CityTimeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, String timeZone, DateTime dateTime});
}

/// @nodoc
class __$$CityTimeImplCopyWithImpl<$Res>
    extends _$CityTimeCopyWithImpl<$Res, _$CityTimeImpl>
    implements _$$CityTimeImplCopyWith<$Res> {
  __$$CityTimeImplCopyWithImpl(
    _$CityTimeImpl _value,
    $Res Function(_$CityTimeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CityTime
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? label = null,
    Object? timeZone = null,
    Object? dateTime = null,
  }) {
    return _then(
      _$CityTimeImpl(
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        timeZone: null == timeZone
            ? _value.timeZone
            : timeZone // ignore: cast_nullable_to_non_nullable
                  as String,
        dateTime: null == dateTime
            ? _value.dateTime
            : dateTime // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$CityTimeImpl implements _CityTime {
  const _$CityTimeImpl({
    required this.label,
    required this.timeZone,
    required this.dateTime,
  });

  @override
  final String label;
  @override
  final String timeZone;
  @override
  final DateTime dateTime;

  @override
  String toString() {
    return 'CityTime(label: $label, timeZone: $timeZone, dateTime: $dateTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CityTimeImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.timeZone, timeZone) ||
                other.timeZone == timeZone) &&
            (identical(other.dateTime, dateTime) ||
                other.dateTime == dateTime));
  }

  @override
  int get hashCode => Object.hash(runtimeType, label, timeZone, dateTime);

  /// Create a copy of CityTime
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CityTimeImplCopyWith<_$CityTimeImpl> get copyWith =>
      __$$CityTimeImplCopyWithImpl<_$CityTimeImpl>(this, _$identity);
}

abstract class _CityTime implements CityTime {
  const factory _CityTime({
    required final String label,
    required final String timeZone,
    required final DateTime dateTime,
  }) = _$CityTimeImpl;

  @override
  String get label;
  @override
  String get timeZone;
  @override
  DateTime get dateTime;

  /// Create a copy of CityTime
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CityTimeImplCopyWith<_$CityTimeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
