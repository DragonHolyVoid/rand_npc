import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/Classes/character_class.dart';

class ClassService {
  static const String baseUrl = 'https://www.dnd5eapi.co';

  static Future<List<CharacterClass>> getAllClasses() async {
    final response = await http.get(Uri.parse('$baseUrl/api/classes'));
    final data = jsonDecode(response.body);
    final results = data['results'] as List;
    List<CharacterClass> classes = [];

    for (final classRef in results) {
      final detailResponse = await http.get(Uri.parse('$baseUrl${classRef['url']}'));
      classes.add( CharacterClass.fromJson(jsonDecode(detailResponse.body)));
    }

    return classes;
  }
}