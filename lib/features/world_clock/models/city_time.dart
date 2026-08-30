import 'package:freezed_annotation/freezed_annotation.dart';

part 'city_time.freezed.dart';

@freezed
class CityTime with _$CityTime {
  const factory CityTime({
    required String label,
    required String timeZone,
    required DateTime dateTime,
  }) = _CityTime;
}
