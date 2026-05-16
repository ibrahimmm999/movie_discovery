class Movie {
  final int id;
  final String title;
  final String overview;
  final String releaseDate;
  final double voteAverage;
  final int runtime;
  final List<String> genres;
  final String posterUrl;
  final String backdropUrl;

  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.releaseDate,
    required this.voteAverage,
    required this.runtime,
    required this.genres,
    required this.posterUrl,
    required this.backdropUrl,
  });

  String get releaseYear => releaseDate.split('-').first;

  String get formattedRuntime {
    final h = runtime ~/ 60;
    final m = runtime % 60;
    if (h == 0) return '${m}m';
    return '${h}h ${m}m';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Movie && other.id == id);

  @override
  int get hashCode => id.hashCode;
}