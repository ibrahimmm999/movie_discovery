import 'package:flutter/material.dart';
import 'package:movie_discovery/presentation/providers/favorites_provider.dart';
import 'package:movie_discovery/presentation/widgets/empty_state_widget.dart';
import 'package:movie_discovery/presentation/widgets/movie_tile.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FavoritesProvider>();

    return Scaffold(
      body: SafeArea(child: _buildBody(context, provider)),
    );
  }

  Widget _buildBody(BuildContext context, FavoritesProvider provider) {
    if (provider.status == FavoritesStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.primaryBlueColor),
      );
    }

    if (provider.favoriteMovies.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.favorite_outline_rounded,
        message: 'No favorites yet',
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: AppConstants.paddingL,
            left: AppConstants.paddingM,
            right: AppConstants.paddingM,
            bottom: AppConstants.spaceS,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.favorite_rounded,
                color: AppTheme.primaryBlueColor,
                size: AppConstants.iconS,
              ),
              const SizedBox(width: AppConstants.spaceXS),
              Text(
                '${provider.favoriteMovies.length} saved film${provider.favoriteMovies.length > 1 ? 's' : ''}',
                style: AppTheme.primaryText.copyWith(
                  fontSize: AppConstants.fontM,
                  fontWeight: AppTheme.medium,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ...provider.favoriteMovies.map((movie) => MovieTile(
                      movie: movie,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRouter.detail,
                        arguments: movie,
                      ),
                    )),
                const SizedBox(height: AppConstants.paddingXL * 4),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
