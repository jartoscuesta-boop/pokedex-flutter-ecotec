
import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../services/favorites_service.dart';
import '../services/poke_api_service.dart';

class DetailScreen extends StatefulWidget {
  final dynamic pokemonIdOrName;

  const DetailScreen({super.key, required this.pokemonIdOrName});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final PokeApiService _apiService = PokeApiService();
  final FavoritesService _favoritesService = FavoritesService();

  PokemonDetail? _detail;
  bool _isFavorite = false;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final detail = await _apiService.fetchPokemonDetail(widget.pokemonIdOrName);
      final isFav = await _favoritesService.isFavorite(detail.id);
      setState(() {
        _detail = detail;
        _isFavorite = isFav;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    if (_detail == null) return;
    await _favoritesService.toggleFavorite(_detail!.id);
    final updated = await _favoritesService.isFavorite(_detail!.id);
    setState(() {
      _isFavorite = updated;
    });
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final titleText = _detail != null
        ? '#${_detail!.id.toString().padLeft(3, '0')} ${_capitalize(_detail!.name)}'
        : 'Detalle Pokémon';

    return Scaffold(
      appBar: AppBar(
        title: Text(titleText),
        actions: [
          if (_detail != null)
            IconButton(
              onPressed: _toggleFavorite,
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.redAccent : null,
              ),
            ),
        ],
      ),
      body: _buildBody(),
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
                onPressed: _loadDetail,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );
    }

    final detail = _detail!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 200,
            child: Image.network(
              detail.imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.catching_pokemon,
                size: 96,
                color: Colors.grey,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: detail.types
                .map((type) => Chip(label: Text(_capitalize(type))))
                .toList(),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text('Altura: ${(detail.height / 10).toStringAsFixed(1)} m'),
              Text('Peso: ${(detail.weight / 10).toStringAsFixed(1)} kg'),
            ],
          ),
          const Divider(height: 28),
          Text(
            'Estadísticas base',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 10),
          ...detail.stats.entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_capitalize(entry.key)),
                      Text('${entry.value}'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: (entry.value / 200).clamp(0.0, 1.0),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}