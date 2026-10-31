import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  ApiClient({
    required this.baseUrl,
    this.timeoutSeconds = 30,
  });

  final String baseUrl;
  final int timeoutSeconds;

  Future<Map<String, dynamic>> get( String endpoint, { Map<String, dynamic>? queryParameters }) async {
    final uri = Uri.parse( '$baseUrl$endpoint' ).replace(
      queryParameters: _cleanQueryParams( queryParameters ));

    print('[GET] $uri');

    try {
      final response = await http .get(uri).timeout( Duration(seconds: timeoutSeconds));

      return _handleResponse(response);
    }

    on TimeoutException { throw Exception( 'Request timed out.' );}
  }

  Map<String, dynamic> _handleResponse( http.Response response ) {
    if (response.statusCode >= 200 && response.statusCode < 300)
    { return jsonDecode( response.body ) as Map<String, dynamic>; }

    throw Exception( 'API Error ' '${response.statusCode}: ' '${response.reasonPhrase}' );
  }

  Map<String, String>? _cleanQueryParams( Map<String, dynamic>? params ) {
    if (params == null) return null;

    return params.map( (key, value) => MapEntry( key, value.toString()));
  }
}