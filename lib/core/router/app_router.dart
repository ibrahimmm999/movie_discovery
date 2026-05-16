import 'package:flutter/material.dart';
import 'package:movie_discovery/presentation/pages/main_page.dart';
import 'package:movie_discovery/presentation/pages/movie_detail_page.dart';
import 'package:movie_discovery/presentation/pages/splash_page.dart';
import '../../domain/entities/movie.dart';

class AppRouter {
  static const String splash   = '/';
  static const String main     = '/main';
  static const String detail   = '/detail';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());

      case main:
        return MaterialPageRoute(builder: (_) => const MainPage());

      case detail:
        final movie = settings.arguments as Movie;
        return MaterialPageRoute(builder: (_) => MovieDetailPage(movie: movie));

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Page not found')),
          ),
        );
    }
  }
}