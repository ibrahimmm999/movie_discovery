import '../entities/movie.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMovies();
  Future<List<Movie>> searchMovies(String query);
  Future<List<int>> getFavoriteIds();
  Future<void> addFavorite(int movieId);
  Future<void> removeFavorite(int movieId);
}