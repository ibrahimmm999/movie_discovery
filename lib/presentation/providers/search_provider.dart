import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../domain/entities/movie.dart';
import '../../domain/usecases/movie_usecases.dart';

enum SearchStatus { idle, loading, success, failure }

class SearchProvider extends ChangeNotifier {
  final SearchMoviesUseCase searchMoviesUseCase;

  SearchProvider({required this.searchMoviesUseCase});

  SearchStatus _status = SearchStatus.idle;
  List<Movie> _results = [];
  String? _error;
  String _query = '';
  Timer? _debounce;

  SearchStatus get status => _status;
  List<Movie> get results => _results;
  String? get error => _error;
  String get query => _query;

  void onQueryChanged(String query) {
    _query = query;
    _debounce?.cancel();
    
    if (query.trim().isEmpty) {
      _status = SearchStatus.idle;
      _results = [];
      _error = null;
      notifyListeners();
      return;
    }

    notifyListeners();
    
    _debounce = Timer(const Duration(milliseconds: 500), () => _search(query));
  }

  Future<void> _search(String query) async {
    
    if (query.trim().isEmpty) return;

    _status = SearchStatus.loading;
    notifyListeners();

    try {
      _results = await searchMoviesUseCase(query);
      _status = SearchStatus.success;
      _error = null;
    } catch (e) {
      _status = SearchStatus.failure;
      _error = e.toString();
    }
    notifyListeners();
  }

  void clearSearch() {
    _debounce?.cancel();
    _query = '';
    _results = [];
    _status = SearchStatus.idle;
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}