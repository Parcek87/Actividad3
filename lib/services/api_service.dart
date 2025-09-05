import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class ApiService {
  static const String baseUrl = "https://pokeapi.co/api/v2";

  Future<List<Pokemon>> fetchPokemons() async {
    final response = await http.get(Uri.parse("$baseUrl/pokemon?limit=20"));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((json) => Pokemon.fromJson(json)).toList();
    } else {
      throw Exception("Error al cargar Pokémon");
    }
  }
}
