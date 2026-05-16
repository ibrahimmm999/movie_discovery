import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:movie_discovery/core/constants/app_constants.dart';
import 'package:movie_discovery/core/router/app_router.dart';
import 'package:movie_discovery/core/theme/app_theme.dart';
import 'package:movie_discovery/presentation/providers/favorites_provider.dart';
import 'package:movie_discovery/presentation/providers/movie_list_provider.dart';
import 'package:provider/provider.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadData());
    super.initState();
  }

  Future<void> _loadData() async {
    await Future.wait([
      context.read<MovieListProvider>().loadMovies(),
      context.read<FavoritesProvider>().loadFavorites(),
      Future.delayed(const Duration(seconds: 3)),
    ]);
 
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRouter.main);
  }

  @override
  void dispose() {
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 180,
            ),
            SizedBox(height: AppConstants.paddingM),
            Text(
              'Movie Discovery',
              style: AppTheme.primaryText.copyWith(
                    fontSize: 24,
                    fontWeight: AppTheme.medium
                  ),
            ),SizedBox(height: AppConstants.paddingL,),
            LoadingAnimationWidget.horizontalRotatingDots(
              color: AppTheme.primaryRedColor,
              size: 48,
            ),
          ],
        ),
      ),
    );
  }
}