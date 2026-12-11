class PokemonItem {
  final int id;
  final String name;
  final String imageUrl;

  PokemonItem({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  static int _extractIdFromUrl(String url) {
    final segments = url
        .split('/')
        .where((segment) => segment.isNotEmpty)
        .toList();
    if (segments.isEmpty) return 0;
    return int.tryParse(segments.last) ?? 0;
  }

  factory PokemonItem.fromListJson(Map<String, dynamic> json) {
    final name = (json['name'] as String?) ?? 'desconocido';
    final url = (json['url'] as String?) ?? '';
    final id = _extractIdFromUrl(url);
    final imageUrl = id > 0
        ? 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png'
        : 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/0.png';

    return PokemonItem(id: id, name: name, imageUrl: imageUrl);
  }
}

class PokemonDetail {
  final int id;
  final String name;
  final String imageUrl;
  final int height;
  final int weight;
  final List<String> types;
  final Map<String, int> stats;

  PokemonDetail({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.height,
    required this.weight,
    required this.types,
    required this.stats,
  });

  factory PokemonDetail.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] as int?) ?? 0;
    final name = (json['name'] as String?) ?? 'desconocido';
    final height = (json['height'] as int?) ?? 0;
    final weight = (json['weight'] as int?) ?? 0;

    final sprites = json['sprites'] as Map<String, dynamic>?;
    final other = sprites?['other'] as Map<String, dynamic>?;
    final officialArtwork =
        other?['official-artwork'] as Map<String, dynamic>?;

    final imageUrl = (officialArtwork?['front_default'] as String?) ??
        (sprites?['front_default'] as String?) ??
        'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

    final rawTypes = (json['types'] as List<dynamic>?) ?? [];
    final types = rawTypes
        .map((entry) {
          final typeObj = (entry as Map<String, dynamic>?)?['type']
              as Map<String, dynamic>?;
          return (typeObj?['name'] as String?) ?? '';
        })
        .where((t) => t.isNotEmpty)
        .toList();

    final rawStats = (json['stats'] as List<dynamic>?) ?? [];
    final Map<String, int> stats = {};
    for (final entry in rawStats) {
      final mapEntry = entry as Map<String, dynamic>?;
      final statObj = mapEntry?['stat'] as Map<String, dynamic>?;
      final statName = (statObj?['name'] as String?) ?? 'stat';
      final baseStat = (mapEntry?['base_stat'] as int?) ?? 0;
      stats[statName] = baseStat;
    }

    return PokemonDetail(
      id: id,
      name: name,
      imageUrl: imageUrl,
      height: height,
      weight: weight,
      types: types,
      stats: stats,
    );
  }
}