import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/launch.dart';
import '../models/rocket.dart';

class SpaceXApiService {
  static Future<List<Launch>> getPastLaunches() async {
    final uri = Uri.parse('https://api.spacexdata.com/v5/launches/past?limit=30&order=desc');
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final List decoded = jsonDecode(response.body);
      return decoded.map((e) => Launch.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load past launches');
    }
  }

  static Future<List<Launch>> getUpcomingLaunches() async {
    final uri = Uri.parse('https://api.spacexdata.com/v5/launches/upcoming');
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final List decoded = jsonDecode(response.body);
      return decoded.map((e) => Launch.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load upcoming launches');
    }
  }

static Future<List<Rocket>> getRockets() async {
  final uri = Uri.parse('https://api.spacexdata.com/v4/rockets');
  final response = await http.get(uri);

  if (response.statusCode == 200) {
    final List decoded = jsonDecode(response.body);
    return decoded.map((e) => Rocket.fromJson(e)).toList();
  } else {
    throw Exception('Failed to load rockets');
  }
}

}
