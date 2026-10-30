import 'package:dio/dio.dart';

class Open5eClient {
  final Dio _dio;

  Open5eClient(this._dio);

  Future<Map<String, dynamic>> getPage( String endpoint, ) async {
    final response = await _dio.get(endpoint);

    return Map<String, dynamic>.from( response.data, );
  }

  Future<Map<String, dynamic>> getByUrl( String url, ) async {
    final response = await _dio.get(url);

    return Map<String, dynamic>.from( response.data, );
  }
}