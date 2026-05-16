import 'package:flutter/material.dart';
import 'package:movie_discovery/core/constants/app_constants.dart';
import 'package:movie_discovery/core/router/app_router.dart';
import 'package:movie_discovery/core/theme/app_theme.dart';
import 'package:movie_discovery/presentation/providers/movie_list_provider.dart';
import 'package:movie_discovery/presentation/widgets/app_error_widget.dart';
import 'package:movie_discovery/presentation/widgets/movie_card.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final movieListProvider = context.watch<MovieListProvider>();

    return Scaffold(
      body: SafeArea(
        child: _buildBody(context, movieListProvider),
      ),
    );
  }

  Widget _buildBody(BuildContext context, MovieListProvider provider) {
    // Initial/Loading state
    if (provider.status == MovieListStatus.initial ||
        (provider.status == MovieListStatus.loading &&
            provider.recentMovies.isEmpty)) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.primaryBlueColor),
      );
    }

    // Error state
    if (provider.status == MovieListStatus.failure &&
        provider.recentMovies.isEmpty) {
      return AppErrorWidget(
        message: provider.error ?? 'Something went wrong',
        onRetry: () => provider.loadMovies(),
      );
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppConstants.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppConstants.paddingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Movie Discovery',
                    style: AppTheme.primaryText.copyWith(
                        fontSize: 24, fontWeight: AppTheme.bold),
                  ),
                  const SizedBox(height: AppConstants.paddingS),
                  Text(
                    'Discover movies that you might like',
                    style: AppTheme.primaryText.copyWith(
                        fontSize: 12,
                        fontWeight: AppTheme.regular,
                        color: AppTheme.primaryBlueColor),
                  ),
                  const SizedBox(height: AppConstants.paddingL),
                  Text(
                    'Recently Added',
                    style: AppTheme.primaryText.copyWith(
                        fontSize: 16, fontWeight: AppTheme.semibold),
                  ),
                  const SizedBox(height: AppConstants.paddingM),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: AppConstants.paddingM),
                  ...provider.recentMovies.map((movie) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: MovieCard(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRouter.detail,
                            arguments: movie,
                          ),
                          title: movie.title,
                          posterUrl: movie.posterUrl,
                          rating: movie.voteAverage,
                          releaseYear: movie.releaseDate.split('-')[0],
                        ),
                      )),
                  const SizedBox(width: AppConstants.paddingM),
                ],
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppConstants.paddingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppConstants.paddingL),
                  Text(
                    'Top Rated',
                    style: AppTheme.primaryText.copyWith(
                        fontSize: 16, fontWeight: AppTheme.semibold),
                  ),
                  const SizedBox(height: AppConstants.paddingM),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: AppConstants.paddingM),
                  ...provider.topRatedMovies.map((movie) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: MovieCard(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRouter.detail,
                            arguments: movie,
                          ),
                          title: movie.title,
                          posterUrl: movie.posterUrl,
                          rating: movie.voteAverage,
                          releaseYear: movie.releaseDate.split('-')[0],
                        ),
                      )),
                  const SizedBox(width: AppConstants.paddingM),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.paddingXL),
            const SizedBox(height: AppConstants.paddingXL),
          ],
        ),
      ),
    );
  }
}
