import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/backgrounds.dart';

class BackgroundService {
  static const String baseUrl = 'https://www.dnd5eapi.co';

  static Future<List<Background>> getAllBackgrounds() async {
    final response = await http.get(Uri.parse('$baseUrl/api/backgrounds'));

    if (response.statusCode != 200) {
      throw Exception( 'Failed to load backgrounds');
    }

    final data = jsonDecode(response.body);
    final results = data['results'] as List;

    List<Background> backgrounds = [];

    for (var backgroundRef in results) {
      final detailResponse = await http.get(Uri.parse('$baseUrl${backgroundRef['url']}'));

      backgrounds.add( Background.fromJson(jsonDecode(detailResponse.body)));
    }

    return backgrounds;
  }
}