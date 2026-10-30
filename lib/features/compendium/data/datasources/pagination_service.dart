import 'package:rand_npc/core/network/open5e_client.dart';

class PaginationService {
  final Open5eClient client;

  PaginationService(this.client);

  Future<List<Map<String, dynamic>>> getAllPages( String endpoint ) async {
    String? nextUrl = endpoint;

    final List<Map<String, dynamic>> results = [];

    while (nextUrl != null) {
      final response = await client.getPage(nextUrl);

      final pageResults = (response['results'] as List<dynamic>).map( (e) => Map<String, dynamic>.from(e) ).toList();

      results.addAll(pageResults);

      nextUrl = response['next'];
    }

    return results;
  }
}