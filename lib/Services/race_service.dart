import 'package:rand_npc/Models/Races/race.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RaceService {
  static const String baseUrl = 'https://www.dnd5eapi.co';

  static Future<List<Race>>
    getAllRaces() async {
      final response = await http.get(Uri.parse('$baseUrl/api/races'));
      final raceList = jsonDecode(response.body)['results'];

      List<Race> races = [];

      for (var raceRef in raceList) {
        final raceResponse = await http.get(Uri.parse( '$baseUrl${raceRef['url']}'));
        races.add(Race.fromJson(jsonDecode(raceResponse.body)));
      }

      return races;
    }
}