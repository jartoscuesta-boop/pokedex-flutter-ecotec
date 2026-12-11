import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _keyFavorites = 'favorite_pokemon_ids';

  Future<Set<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final savedList = prefs.getStringList(_keyFavorites) ?? [];
    return savedList
        .map((idStr) => int.tryParse(idStr))
        .whereType<int>()
        .toSet();
  }

  Future<bool> isFavorite(int id) async {
    final favorites = await getFavoriteIds();
    return favorites.contains(id);
  }

  Future<Set<int>> toggleFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavoriteIds();

    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }

    await prefs.setStringList(
      _keyFavorites,
      favorites.map((e) => e.toString()).toList(),
    );

    return favorites;
  }
}