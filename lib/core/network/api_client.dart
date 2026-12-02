import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_config.dart';

/// Error shown to the user when data cannot be loaded.
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// The ONLY place that calls the internet.
///
/// Every answer is also saved on the phone (SharedPreferences).
/// If there is no internet, the last saved answer is used,
/// so the app keeps working offline.
///
///   final json = await apiClient.getJson('https://…');
class ApiClient {
  ApiClient({http.Client? httpClient}) : _http = httpClient ?? http.Client();

  final http.Client _http;

  static const _cachePrefix = 'api_cache:';

  /// Downloads a JSON document.
  ///
  /// [cacheOnly] = true → use the saved copy when it exists and don't call
  /// the network at all (good for data that never changes, like the Quran).
  Future<dynamic> getJson(String url, {bool cacheOnly = false}) async {
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = '$_cachePrefix$url';
    final cached = prefs.getString(cacheKey);

    if (cacheOnly && cached != null) return jsonDecode(cached);

    try {
      final response = await _http
          .get(Uri.parse(url))
          .timeout(AppConfig.requestTimeout);

      if (response.statusCode == 404) {
        throw const ApiException('لا توجد بيانات.');
      }
      if (response.statusCode != 200) {
        throw ApiException('خطأ في الخادم (${response.statusCode}).');
      }

      final body = utf8.decode(response.bodyBytes);
      await prefs.setString(cacheKey, body);
      return jsonDecode(body);
    } on ApiException {
      rethrow;
    } catch (_) {
      // No internet or timeout → use the saved copy if we have one.
      if (cached != null) return jsonDecode(cached);
      throw const ApiException('تعذّر الاتصال بالإنترنت. حاول مرة أخرى.');
    }
  }
}
