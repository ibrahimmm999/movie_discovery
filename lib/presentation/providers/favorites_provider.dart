import 'package:flutter/foundation.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/movie_usecases.dart';

enum FavoritesStatus { initial, loading, success, failure }

class FavoritesProvider extends ChangeNotifier {
  final GetFavoriteIdsUseCase getFavoriteIdsUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;
  final Future<List<Movie>> Function() getAllMovies;

  FavoritesProvider({
    required this.getFavoriteIdsUseCase,
    required this.toggleFavoriteUseCase,
    required this.getAllMovies,
  });

  FavoritesStatus _status = FavoritesStatus.initial;
  Set<int> _favoriteIds = {};
  List<Movie> _favoriteMovies = [];

  FavoritesStatus get status => _status;
  Set<int> get favoriteIds => _favoriteIds;
  List<Movie> get favoriteMovies => _favoriteMovies;

  bool isFavorite(int movieId) => _favoriteIds.contains(movieId);

  Future<void> loadFavorites() async {
    _status = FavoritesStatus.loading;
    notifyListeners();

    try {
      final ids = await getFavoriteIdsUseCase();
      _favoriteIds = ids.toSet();
      final allMovies = await getAllMovies();
      _favoriteMovies = allMovies
          .where((m) => _favoriteIds.contains(m.id))
          .toList();
      _status = FavoritesStatus.success;
    } catch (e) {
      _status = FavoritesStatus.failure;
    }
    notifyListeners();
  }

  Future<void> toggleFavorite(Movie movie) async {
    final alreadyFav = _favoriteIds.contains(movie.id);
    if (alreadyFav) {
      _favoriteIds.remove(movie.id);
      _favoriteMovies.removeWhere((m) => m.id == movie.id);
    } else {
      _favoriteIds.add(movie.id);
      _favoriteMovies.add(movie);
    }
    notifyListeners();

    await toggleFavoriteUseCase(movie.id, !alreadyFav);
  }
}