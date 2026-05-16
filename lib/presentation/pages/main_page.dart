import 'package:flutter/material.dart';
import 'package:movie_discovery/core/constants/app_constants.dart';
import 'package:movie_discovery/presentation/providers/page_provider.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import 'favorites_page.dart';
import 'home_page.dart';
import 'movies_page.dart';
import 'search_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    PageProvider pageProvider = context.watch<PageProvider>();
    Widget buildContent() {
      int newPage = pageProvider.page;
      switch (newPage) {
        case 0:
          {
            return const HomePage();
          }
        case 1:
          {
            return const MoviesPage();
          }
        case 2:
          {
            return const SearchPage();
          }
        case 3:
          {
            return const FavoritesPage();
          }
        default:
          {
            return const HomePage();
          }
      }
    }

    Widget customBottomNavigation() {
      PageProvider pageProvider = context.watch<PageProvider>();
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppConstants.radiusXL),
            topRight: Radius.circular(AppConstants.radiusXL),
          ),
          color: AppTheme.whiteColor,
        ),
        child:  Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            NavigationItem(
              icon:  pageProvider.page == 0 ? Icons.home : Icons.home_outlined,
              label: 'Home',
              index: 0,
            ),
            NavigationItem(
              icon: pageProvider.page == 1 ? Icons.movie : Icons.movie_outlined,
              label: 'Movies',
              index: 1,
            ),
            NavigationItem(
              icon: pageProvider.page == 2 ? Icons.search : Icons.search_outlined,
              label: 'Search',
              index: 2,
            ),
            NavigationItem(
              icon: pageProvider.page == 3 ? Icons.favorite : Icons.favorite_outline,
              label: 'Favorites',
              index: 3,
            )
          ],
        ),
      );
    }


    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppTheme.backgroundColor,
      body: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          buildContent(),
          customBottomNavigation(),
        ],
      ),
    );
  }
}

class NavigationItem extends StatelessWidget {
  const NavigationItem({
    required this.icon,
    required this.label,
    required this.index,
    super.key,
  });

  final String label;
  final IconData icon;
  final int index;

  @override
  Widget build(BuildContext context) {
    PageProvider pageProvider = Provider.of<PageProvider>(context);

    return GestureDetector(
      onTap: () {
        pageProvider.setPage = index;
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 32,
            color: pageProvider.page == index
                ? AppTheme.primaryBlueColor
                : AppTheme.darkColor,
          ),
          Text(
            label,
            style: pageProvider.page == index
                ? AppTheme.primaryText.copyWith(
                    fontSize: 12,
                    fontWeight: AppTheme.medium,
                    color: AppTheme.primaryBlueColor,
                  ) : AppTheme.primaryText.copyWith(
                    fontSize: 12,
                    fontWeight: AppTheme.medium,
                    color: AppTheme.darkColor,
                  ),
          ),
        ],
      ),
    );
  }
}
