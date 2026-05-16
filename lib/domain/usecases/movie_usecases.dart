import '../entities/movie.dart';
import '../repositories/movie_repository.dart';

class GetMoviesUseCase {
  final MovieRepository repository;
  GetMoviesUseCase(this.repository);

  Future<List<Movie>> call() => repository.getMovies();
}

class SearchMoviesUseCase {
  final MovieRepository repository;
  SearchMoviesUseCase(this.repository);

  Future<List<Movie>> call(String query) => repository.searchMovies(query);
}

class GetFavoriteIdsUseCase {
  final MovieRepository repository;
  GetFavoriteIdsUseCase(this.repository);

  Future<List<int>> call() => repository.getFavoriteIds();
}

class ToggleFavoriteUseCase {
  final MovieRepository repository;
  ToggleFavoriteUseCase(this.repository);

  Future<void> call(int movieId, bool isFavorite) {
    return isFavorite
        ? repository.addFavorite(movieId)
        : repository.removeFavorite(movieId);
  }
}