import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:movie_discovery/presentation/widgets/genre_chip.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/movie.dart';

class MovieTile extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const MovieTile({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: AppTheme.whiteColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(16),
                ),
                child: CachedNetworkImage(
                  imageUrl: movie.posterUrl,
                  width: 90,
                  // height: 130,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => Container(
                    width: 90,
                    // height: 130,
                    color: AppTheme.surface,
                    child: const Icon(
                      Icons.movie_outlined,
                      color: AppTheme.primaryBlueColor,
                    ),
                  ),
                  errorWidget: (_, _, _) => Container(
                    width: 90,
                    // height: 130,
                    color: AppTheme.surface,
                    child: const Icon(
                      Icons.broken_image_outlined,
                      color: AppTheme.primaryRedColor,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: AppTheme.gold,
                            size: 15,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            movie.voteAverage.toStringAsFixed(1),
                            style: const TextStyle(
                              color: AppTheme.gold,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(
                            Icons.calendar_today_outlined,
                            color: AppTheme.subtle,
                            size: 12,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            movie.releaseYear,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          const SizedBox(width: 12),
                          const Icon(
                            Icons.schedule_outlined,
                            color: AppTheme.subtle,
                            size: 12,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            movie.formattedRuntime,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: movie.genres
                            .take(3)
                            .map((g) => GenreChip(genre: g))
                            .toList(),
                      ),
                      const SizedBox(height: 8),
                      
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}