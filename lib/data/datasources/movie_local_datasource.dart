import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie_model.dart';

abstract class MovieLocalDataSource {
  Future<List<MovieModel>> getMovies();
  Future<List<int>> getFavoriteIds();
  Future<void> saveFavoriteIds(List<int> ids);
}

class MovieLocalDataSourceImpl implements MovieLocalDataSource {
  static const String _favKey = 'favorite_movie_ids';

  @override
  Future<List<MovieModel>> getMovies() async {
    final raw = await rootBundle.loadString('assets/data/movies.json');
    final data = json.decode(raw) as Map<String, dynamic>;
    final list = data['movies'] as List<dynamic>;
    return list
        .map((e) => MovieModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_favKey) ?? [];
    return raw.map(int.parse).toList();
  }

  @override
  Future<void> saveFavoriteIds(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favKey, ids.map((e) => e.toString()).toList());
  }
}