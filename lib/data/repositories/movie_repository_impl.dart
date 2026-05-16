import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_local_datasource.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieLocalDataSource localDataSource;

  MovieRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Movie>> getMovies() async {
    return await localDataSource.getMovies();
  }

  @override
  Future<List<Movie>> searchMovies(String query) async {
    final all = await localDataSource.getMovies();
    if (query.trim().isEmpty) return all;
    final lower = query.toLowerCase();
    return all
        .where((m) => m.title.toLowerCase().contains(lower))
        .toList();
  }

  @override
  Future<List<int>> getFavoriteIds() async {
    return await localDataSource.getFavoriteIds();
  }

  @override
  Future<void> addFavorite(int movieId) async {
    final ids = await localDataSource.getFavoriteIds();
    if (!ids.contains(movieId)) {
      ids.add(movieId);
      await localDataSource.saveFavoriteIds(ids);
    }
  }

  @override
  Future<void> removeFavorite(int movieId) async {
    final ids = await localDataSource.getFavoriteIds();
    ids.remove(movieId);
    await localDataSource.saveFavoriteIds(ids);
  }
}