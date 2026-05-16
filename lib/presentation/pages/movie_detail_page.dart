import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movie_discovery/domain/entities/movie.dart';
import 'package:movie_discovery/presentation/providers/favorites_provider.dart';
import 'package:movie_discovery/presentation/widgets/genre_chip.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';

class MovieDetailPage extends StatelessWidget {
  final Movie movie;
  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    FavoritesProvider favoritesProvider = context.watch<FavoritesProvider>();
    const double backdropHeight = 300;
    const double posterWidth = 110;
    const double posterHeight = 160;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CachedNetworkImage(
                  imageUrl: movie.backdropUrl,
                  width: double.infinity,
                  height: backdropHeight,
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.4),
                          AppTheme.backgroundColor,
                        ],
                        stops: const [0.6, 0.8, 1.0],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -posterHeight / 4,
                  left: AppConstants.paddingM,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: movie.posterUrl,
                        width: posterWidth,
                        height: posterHeight,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).padding.top + 10,
                  left: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withOpacity(0.5),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: posterHeight / 4 + 20),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: AppTheme.primaryText.copyWith(
                      fontSize: 24, 
                      fontWeight: AppTheme.bold
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: AppTheme.gold, size: 20),
                      const SizedBox(width: 4),
                      Text('${movie.voteAverage}', style: AppTheme.primaryText),
                      const SizedBox(width: 16),
                      const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(movie.releaseYear, style: AppTheme.primaryText),
                      const SizedBox(width: 16),
                      const Icon(Icons.timer_outlined, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(movie.formattedRuntime, style: AppTheme.primaryText),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    children: movie.genres.map((genre) => GenreChip(genre: genre)).toList(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    movie.overview,
                    style: AppTheme.primaryText.copyWith(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: (){
                      favoritesProvider.toggleFavorite(movie);
                    }, style: ElevatedButton.styleFrom(
                      backgroundColor: favoritesProvider.isFavorite(movie.id) ? AppTheme.primaryRedColor : AppTheme.primaryBlueColor,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppConstants.radiusM),
                      ),
                    ), child: Text(favoritesProvider.isFavorite(movie.id) ? "Remove from Favorites" : "Add to Favorites", style: AppTheme.primaryText.copyWith(color: AppTheme.whiteColor),),),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}