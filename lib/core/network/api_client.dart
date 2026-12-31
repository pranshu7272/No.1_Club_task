import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';
import 'api_exception.dart';

class ApiClient {
  const ApiClient(this._client);

  final http.Client _client;

  Future<dynamic> get(String path) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$path');
    try {
      final response = await _client.get(uri).timeout(ApiConstants.timeout);
      if (response.statusCode != 200) {
        throw ApiException(
          'The server returned an error (${response.statusCode}).',
        );
      }
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on TimeoutException {
      throw const ApiException('The request timed out. Please try again.');
    } on http.ClientException {
      throw const ApiException('Could not connect. Check your internet.');
    } on FormatException {
      throw const ApiException('The server sent an unreadable response.');
    }
  }
}
