import 'package:flutter/material.dart';
import 'package:movie_discovery/core/router/app_router.dart';
import 'package:movie_discovery/data/datasources/movie_local_datasource.dart';
import 'package:movie_discovery/data/repositories/movie_repository_impl.dart';
import 'package:movie_discovery/domain/usecases/movie_usecases.dart';
import 'package:movie_discovery/presentation/providers/favorites_provider.dart';
import 'package:movie_discovery/presentation/providers/movie_list_provider.dart';
import 'package:movie_discovery/presentation/providers/page_provider.dart';
import 'package:movie_discovery/presentation/providers/search_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final localDataSource = MovieLocalDataSourceImpl();
    final repository = MovieRepositoryImpl(localDataSource: localDataSource);
 
    final getMoviesUseCase = GetMoviesUseCase(repository);
    final searchMoviesUseCase = SearchMoviesUseCase(repository);
    final getFavoriteIdsUseCase = GetFavoriteIdsUseCase(repository);
    final toggleFavoriteUseCase = ToggleFavoriteUseCase(repository);
    
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => PageProvider()
        ),
        ChangeNotifierProvider(
          create: (_) => MovieListProvider(
            getMoviesUseCase: getMoviesUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => SearchProvider(
            searchMoviesUseCase: searchMoviesUseCase,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(
            getFavoriteIdsUseCase: getFavoriteIdsUseCase,
            toggleFavoriteUseCase: toggleFavoriteUseCase,
            getAllMovies: () => getMoviesUseCase(),
          ),
        ),
      ],
      child: MaterialApp(
       debugShowCheckedModeBanner: false,
        initialRoute: AppRouter.splash,
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
