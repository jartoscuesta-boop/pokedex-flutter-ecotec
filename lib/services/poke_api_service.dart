import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokeApiService {
  static const String _baseUrl = 'https://pokeapi.co/api/v2';

  Future<List<PokemonItem>> fetchPokemonList({
    int limit = 30,
    int offset = 0,
  }) async {
    final uri = Uri.parse('$_baseUrl/pokemon?limit=$limit&offset=$offset');

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) {
        throw Exception('Error al cargar lista (HTTP ${response.statusCode})');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final results = (data['results'] as List<dynamic>?) ?? [];

      return results
          .map((item) => PokemonItem.fromListJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error de conexión con PokéAPI: $e');
    }
  }

  Future<PokemonDetail> fetchPokemonDetail(dynamic idOrName) async {
    final uri = Uri.parse('$_baseUrl/pokemon/$idOrName');

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 15));
      if (response.statusCode == 404) {
        throw Exception('No se encontró el Pokémon "$idOrName".');
      }
      if (response.statusCode != 200) {
        throw Exception('Error al cargar detalle (HTTP ${response.statusCode})');
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return PokemonDetail.fromJson(data);
    } catch (e) {
      throw Exception('Error al consultar "$idOrName": $e');
    }
  }
}