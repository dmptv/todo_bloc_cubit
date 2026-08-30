import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/city_time.dart';

/// Thin wrapper around timeapi.io's current-time-by-zone endpoint.
class TimeApiClient {
  TimeApiClient({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client();

  static const _baseUrl = 'https://timeapi.io/api/time/current/zone';

  final http.Client _httpClient;

  Future<CityTime> fetchZone({
    required String label,
    required String timeZone,
  }) async {
    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'timeZone': timeZone,
    });
    final response = await _httpClient.get(uri);
    if (response.statusCode != 200) {
      throw Exception(
        'timeapi.io returned ${response.statusCode} for $timeZone',
      );
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return CityTime(
      label: label,
      timeZone: timeZone,
      dateTime: DateTime.parse(json['dateTime'] as String),
    );
  }
}
