import 'package:flutter/material.dart';
import 'package:movie_discovery/presentation/providers/movie_list_provider.dart';
import 'package:movie_discovery/presentation/widgets/app_error_widget.dart';
import 'package:movie_discovery/presentation/widgets/empty_state_widget.dart';
import 'package:movie_discovery/presentation/widgets/movie_tile.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    if (currentScroll >= maxScroll - AppConstants.loadMoreThreshold) {
      context.read<MovieListProvider>().loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MovieListProvider>();

    return Scaffold(
      body: SafeArea(
        child: _buildBody(provider),
      ),
    );
  }

  Widget _buildBody(MovieListProvider provider) {
    // Initial loading
    if (provider.status == MovieListStatus.loading &&
        provider.displayedMovies.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.primaryBlueColor),
      );
    }

    // Error state
    if (provider.status == MovieListStatus.failure &&
        provider.displayedMovies.isEmpty) {
      return AppErrorWidget(
        message: provider.error ?? 'Something went wrong',
        onRetry: () => provider.loadMovies(),
      );
    }

    // Empty state
    if (provider.status == MovieListStatus.success &&
        provider.displayedMovies.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.movie_outlined,
        message: 'No movies found',
      );
    }

    return RefreshIndicator(
      color: AppTheme.primaryBlueColor,
      backgroundColor: AppTheme.whiteColor,
      onRefresh: () => provider.loadMovies(refresh: true),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(
          top: AppConstants.paddingS,
          bottom: AppConstants.bottomNavHeight + AppConstants.paddingXL,
        ),
        itemCount: provider.displayedMovies.length + 1,
        itemBuilder: (context, index) {
          // Load more indicator at bottom
          if (index == provider.displayedMovies.length) {
            if (provider.isLoadingMore) {
              return const Padding(
                padding: EdgeInsets.all(AppConstants.paddingM),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppTheme.primaryBlueColor,
                    strokeWidth: 2,
                  ),
                ),
              );
            }
            if (!provider.hasMore) {
              return Padding(
                padding: const EdgeInsets.only(
                  top: AppConstants.paddingM,
                  bottom: AppConstants.paddingXL * 4,
                  right: AppConstants.paddingL,
                  left: AppConstants.paddingL,
                ),
                child: Center(
                  child: Text(
                    'All ${provider.displayedMovies.length} movies loaded',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          }

          final movie = provider.displayedMovies[index];
          return MovieTile(
            movie: movie,
            onTap: () => Navigator.pushNamed(
              context,
              AppRouter.detail,
              arguments: movie,
            ),
          );
        },
      ),
    );
  }
}
