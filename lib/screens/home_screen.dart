import 'package:flutter/material.dart';
import '../main.dart';
import '../models/pokemon.dart';
import '../services/favorites_service.dart';
import '../services/poke_api_service.dart';
import '../widgets/pokemon_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PokeApiService _apiService = PokeApiService();
  final FavoritesService _favoritesService = FavoritesService();
  final TextEditingController _searchController = TextEditingController();

  List<PokemonItem> _allPokemon = [];
  List<PokemonItem> _filteredPokemon = [];
  Set<int> _favoriteIds = {};
  bool _isLoading = true;
  String? _errorMessage;
  bool _onlyFavorites = false;

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_applyFilters);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final results = await Future.wait([
        _apiService.fetchPokemonList(limit: 151, offset: 0),
        _favoritesService.getFavoriteIds(),
      ]);

      setState(() {
        _allPokemon = results[0] as List<PokemonItem>;
        _favoriteIds = results[1] as Set<int>;
        _isLoading = false;
      });
      _applyFilters();
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  void _applyFilters() {
    final query = _searchController.text.trim().toLowerCase();

    setState(() {
      _filteredPokemon = _allPokemon.where((pokemon) {
        final matchesFav = !_onlyFavorites || _favoriteIds.contains(pokemon.id);
        final matchesQuery = query.isEmpty ||
            pokemon.name.toLowerCase().contains(query) ||
            pokemon.id.toString() == query;
        return matchesFav && matchesQuery;
      }).toList();
    });
  }

  Future<void> _handleToggleFavorite(int id) async {
    final updated = await _favoritesService.toggleFavorite(id);
    setState(() {
      _favoriteIds = updated;
    });
    _applyFilters();
  }

  Future<void> _openDetail(dynamic idOrName) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(pokemonIdOrName: idOrName),
      ),
    );
    final refreshedFavs = await _favoritesService.getFavoriteIds();
    setState(() {
      _favoriteIds = refreshedFavs;
    });
    _applyFilters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex Ecotec'),
        actions: [
          ValueListenableBuilder<bool>(
            valueListenable: themeNotifier,
            builder: (context, isDark, _) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(isDark ? Icons.dark_mode : Icons.light_mode, size: 18),
                  Switch(
                    value: isDark,
                    onChanged: (value) => toggleAppTheme(value),
                  ),
                ],
              );
            },
          ),
          IconButton(
            tooltip: _onlyFavorites ? 'Ver todos' : 'Solo favoritos',
            onPressed: () {
              setState(() {
                _onlyFavorites = !_onlyFavorites;
              });
              _applyFilters();
            },
            icon: Icon(
              _onlyFavorites ? Icons.favorite : Icons.favorite_border,
              color: _onlyFavorites ? Colors.redAccent : null,
            ),
          ),
          IconButton(
            tooltip: 'Buscar #329',
            onPressed: () => _openDetail(329),
            icon: const Icon(Icons.catching_pokemon),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o ID (ej. 329)...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => _searchController.clear(),
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_errorMessage!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadData,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    if (_filteredPokemon.isEmpty) {
      return const Center(
        child: Text('No se encontraron Pokémon con ese filtro.'),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: _filteredPokemon.length,
      itemBuilder: (context, index) {
        final pokemon = _filteredPokemon[index];
        return PokemonCard(
          pokemon: pokemon,
          isFavorite: _favoriteIds.contains(pokemon.id),
          onTap: () => _openDetail(pokemon.id),
          onToggleFavorite: () => _handleToggleFavorite(pokemon.id),
        );
      },
    );
  }
}