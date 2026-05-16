import 'package:flutter/material.dart';
import 'package:movie_discovery/presentation/providers/search_provider.dart';
import 'package:movie_discovery/presentation/widgets/app_error_widget.dart';
import 'package:movie_discovery/presentation/widgets/empty_state_widget.dart';
import 'package:movie_discovery/presentation/widgets/movie_tile.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SearchProvider>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: AppConstants.paddingM,
                top: AppConstants.spaceXL,
                right: AppConstants.paddingM,
                bottom: AppConstants.paddingM,
              ),
              child: TextField(
                controller: _controller,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onSubmitted: (val) =>
                    context.read<SearchProvider>().onQueryChanged(val),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.darkColor,
                    ),
                decoration: InputDecoration(
                  hintText: 'Search movies...',
                  prefixIcon:
                      const Icon(Icons.search_rounded, size: AppConstants.iconM),
                  suffixIcon: provider.query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded,
                              size: AppConstants.iconM),
                          onPressed: () {
                            _controller.clear();
                            context.read<SearchProvider>().clearSearch();
                          },
                        )
                      : const SizedBox.shrink(),
                ),
                onChanged: (val) =>
                    context.read<SearchProvider>().onQueryChanged(val),
              ),
            ),
            Expanded(
              child: _buildResults(provider),
            ),
            const SizedBox(
              height: AppConstants.paddingXL * 3,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildResults(SearchProvider provider) {
    if (provider.status == SearchStatus.idle) {
      return const EmptyStateWidget(
        icon: Icons.search_rounded,
        message: 'Type a movie title to search',
        isPrompt: true,
      );
    }

    if (provider.status == SearchStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.primaryBlueColor),
      );
    }

    if (provider.status == SearchStatus.failure) {
      return AppErrorWidget(
        message: provider.error ?? 'Search failed',
        onRetry: () => provider.onQueryChanged(provider.query),
      );
    }

    if (provider.results.isEmpty) {
      return EmptyStateWidget(
        icon: Icons.movie_filter_outlined,
        message: 'No results for "${provider.query}"',
      );
    }

    return ListView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.only(
        bottom: AppConstants.paddingM,
      ),
      itemCount: provider.results.length,
      itemBuilder: (context, index) {
        final movie = provider.results[index];
        return MovieTile(
          movie: movie,
          onTap: () => Navigator.pushNamed(
            context,
            AppRouter.detail,
            arguments: movie,
          ),
        );
      },
    );
  }
}
