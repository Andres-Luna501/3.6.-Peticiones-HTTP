import 'dart:convert';
import 'package:http/http.dart' as http;

class PokeApiService {
  final String baseUrl = "https://pokeapi.co/api/v2";

  Future<List<String>> fetchPokemonList({int limit = 20}) async {
    final url = Uri.parse("$baseUrl/pokemon?limit=$limit");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List results = data['results'];
      return results.map<String>((p) => p['name'] as String).toList();
    } else {
      throw Exception("Error al obtener Pokémon: ${response.statusCode}");
    }
  }

  // Obtener datos completos de un Pokémon
  Future<Map<String, dynamic>> fetchPokemon(String name) async {
    final url = Uri.parse("$baseUrl/pokemon/$name");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("No se encontró el Pokémon $name");
    }
  }
}
