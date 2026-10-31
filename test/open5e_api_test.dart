import 'package:flutter_test/flutter_test.dart';

import 'package:rand_npc/engine/api/api_client.dart';
import 'package:rand_npc/engine/api/endpoints.dart';
import 'package:rand_npc/engine/api/open5e_api.dart';

void main() {
  test('Species endpoint returns data', () async {
    final api = Open5EApi(ApiClient(baseUrl: Open5EEndpoints.baseUrl));

    final response = await api.getSpecies();

    expect(response.containsKey('results'), true);

    expect(response['results'].length, greaterThan(0));
  });

  test('Classes endpoint returns data', () async {
    final api = Open5EApi(ApiClient(baseUrl: Open5EEndpoints.baseUrl));

    final response = await api.getClasses();

    expect(response.containsKey('results'), true);

    expect(response['results'].length, greaterThan(0));
  });
}