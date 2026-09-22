import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/skills.dart';

class SkillService {
  static const String baseUrl = 'https://www.dnd5eapi.co';

  static Future<List<Skill>> getAllSkills() async {
    final response = await http.get(Uri.parse('$baseUrl/api/skills'));
    final data = jsonDecode(response.body);
    final results = data['results'] as List;

    List<Skill> skills = [];

    for (final skillRef in results) {
      final detailResponse = await http.get(Uri.parse('$baseUrl${skillRef['url']}'));

      skills.add(Skill.fromJson(jsonDecode(detailResponse.body)));
    }

    return skills;
  }
}