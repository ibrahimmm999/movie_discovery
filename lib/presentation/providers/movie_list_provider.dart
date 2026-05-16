import 'package:flutter/foundation.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/movie_usecases.dart';

enum MovieListStatus { initial, loading, success, failure }

class MovieListProvider extends ChangeNotifier {
  final GetMoviesUseCase getMoviesUseCase;

  MovieListProvider({required this.getMoviesUseCase});

  MovieListStatus _status = MovieListStatus.initial;
  List<Movie> _allMovies = [];
  List<Movie> _displayedMovies = [];
  String? _error;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  static const int _pageSize = 6;

  MovieListStatus get status => _status;
  List<Movie> get displayedMovies => _displayedMovies;
  
  List<Movie> get recentMovies {
    List<Movie> sorted = List.from(_allMovies);
    sorted.sort((a, b) => b.releaseDate.compareTo(a.releaseDate));
    return sorted.take(5).toList();
  }

  List<Movie> get topRatedMovies {
    List<Movie> sorted = List.from(_allMovies);
    sorted.sort((a, b) => b.voteAverage.compareTo(a.voteAverage));
    return sorted.take(5).toList();
  }

  List<String> get genres {
  return _allMovies
      .expand((m) => m.genres)
      .toSet()
      .toList()
    ..sort();
  }

  String? get error => _error;
  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> loadMovies({bool refresh = false}) async {
    if (refresh) {
      _status = MovieListStatus.loading;
      _allMovies = [];
      _displayedMovies = [];
      _hasMore = true;
      notifyListeners();
    } else {
      _status = MovieListStatus.loading;
      notifyListeners();
    }

    try {
      // throw Exception("Simulated network error");
      _allMovies = await getMoviesUseCase();
      _displayedMovies = _allMovies.take(_pageSize).toList();
      _hasMore = _allMovies.length > _pageSize;
      _status = MovieListStatus.success;
      _error = null;
    } catch (e) {
      _status = MovieListStatus.failure;
      _error = e.toString();
    }
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore) return;
    _isLoadingMore = true;
    notifyListeners();

    // slight delay
    await Future.delayed(const Duration(milliseconds: 500));

    final nextBatch = _allMovies
        .skip(_displayedMovies.length)
        .take(_pageSize)
        .toList();
    _displayedMovies.addAll(nextBatch);
    _hasMore = _displayedMovies.length < _allMovies.length;
    _isLoadingMore = false;
    notifyListeners();
  }
}