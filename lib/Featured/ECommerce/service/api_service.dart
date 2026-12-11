import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:balancika_demo/Featured/ECommerce/models/menu_item.dart';

class ApiServiceException implements Exception {
  const ApiServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ApiService {
  static const String defaultBaseUrl =
      'http://192.168.123.123:8080/api/items-menu';

  ApiService({
    String baseUrl = defaultBaseUrl,
    HttpClient? client,
    this.timeout = const Duration(seconds: 10),
  }) : baseUrl = baseUrl.replaceFirst(RegExp(r'/$'), ''),
       _client = client ?? HttpClient();

  final String baseUrl;
  final HttpClient _client;
  final Duration timeout;

  Future<List<MenuItemModel>> fetchMenuItems() async {
    try {
      final Uri uri = Uri.parse(baseUrl);
      final HttpClientRequest request = await _client
          .getUrl(uri)
          .timeout(timeout);
      request.headers.set(HttpHeaders.acceptHeader, ContentType.json.mimeType);
      final HttpClientResponse response = await request.close().timeout(
        timeout,
      );
      final String body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(timeout);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiServiceException(
          'Menu request failed (${response.statusCode})'
          '${body.isEmpty ? '' : ': $body'}',
        );
      }

      final dynamic decoded;
      try {
        decoded = jsonDecode(body);
      } on FormatException catch (error) {
        throw ApiServiceException('Menu response was not valid JSON: $error');
      }

      final List<dynamic> entries = _extractItems(decoded);
      return entries
          .map((dynamic item) {
            if (item is! Map<String, dynamic>) {
              throw const ApiServiceException(
                'Menu response contains an item with an invalid format.',
              );
            }
            return MenuItemModel.fromJson(item);
          })
          .toList(growable: false);
    } on ApiServiceException {
      rethrow;
    } on TimeoutException {
      throw ApiServiceException('Menu request timed out.');
    } on SocketException catch (error) {
      throw ApiServiceException('Could not connect to the menu server: $error');
    } on FormatException catch (error) {
      throw ApiServiceException('Invalid menu API URL: $error');
    } on HttpException catch (error) {
      throw ApiServiceException('Menu request failed: $error');
    }
  }

  List<dynamic> _extractItems(dynamic decoded) {
    dynamic payload = decoded;
    if (payload is Map<String, dynamic>) {
      payload = payload['items'] ?? payload['data'] ?? payload['menuItems'];
      if (payload is Map<String, dynamic>) {
        payload = payload['items'] ?? payload['data'] ?? payload['menuItems'];
      }
    }

    if (payload is! List<dynamic>) {
      throw const ApiServiceException(
        'Menu response must be a list or an object containing an items list.',
      );
    }
    return payload;
  }

  void close() => _client.close(force: true);
}
