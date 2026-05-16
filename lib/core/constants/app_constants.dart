class AppConstants {
  AppConstants._(); // prevent instantiation

  // ─── Spacing ───────────────────────────────────────────
  static const double spaceXXS = 2.0;
  static const double spaceXS  = 4.0;
  static const double spaceS   = 8.0;
  static const double spaceM   = 16.0;
  static const double spaceL   = 24.0;
  static const double spaceXL  = 32.0;
  static const double spaceXXL = 48.0;

  // ─── Padding ───────────────────────────────────────────
  static const double paddingXS = 4.0;
  static const double paddingS  = 8.0;
  static const double paddingM  = 16.0;
  static const double paddingL  = 24.0;
  static const double paddingXL = 32.0;

  // ─── Border Radius ─────────────────────────────────────
  static const double radiusXS = 4.0;
  static const double radiusS  = 8.0;
  static const double radiusM  = 12.0;
  static const double radiusL  = 16.0;
  static const double radiusXL = 24.0;
  static const double radiusFull = 999.0; // pill / fully rounded

  // ─── Font Size ─────────────────────────────────────────
  static const double fontXS  = 10.0;
  static const double fontS   = 12.0;
  static const double fontM   = 14.0;
  static const double fontL   = 16.0;
  static const double fontXL  = 18.0;
  static const double fontXXL = 22.0;
  static const double font3XL = 28.0;

  // ─── Icon Size ─────────────────────────────────────────
  static const double iconXS = 12.0;
  static const double iconS  = 16.0;
  static const double iconM  = 20.0;
  static const double iconL  = 24.0;
  static const double iconXL = 32.0;

  // ─── Elevation ─────────────────────────────────────────
  static const double elevationNone = 0.0;
  static const double elevationS    = 2.0;
  static const double elevationM    = 4.0;
  static const double elevationL    = 8.0;

  // ─── Component Sizes ───────────────────────────────────
  static const double posterWidth       = 90.0;
  static const double posterHeight      = 130.0;
  static const double posterWidthLarge  = 160.0;
  static const double posterHeightLarge = 240.0;
  static const double appBarHeight      = 56.0;
  static const double bottomNavHeight   = 60.0;
  static const double cardMinHeight     = 130.0;
  static const double backdropHeight    = 260.0;
  static const double genreChipHeight   = 26.0;

  // ─── Opacity ───────────────────────────────────────────
  static const double opacityDisabled  = 0.38;
  static const double opacitySubtle    = 0.6;
  static const double opacityOverlay   = 0.7;
  static const double opacityFull      = 1.0;

  // ─── Animation Duration ────────────────────────────────
  static const Duration durationFast   = Duration(milliseconds: 150);
  static const Duration durationNormal = Duration(milliseconds: 300);
  static const Duration durationSlow   = Duration(milliseconds: 500);

  // ─── Debounce ──────────────────────────────────────────
  static const Duration searchDebounce = Duration(milliseconds: 300);

  // ─── Pagination ────────────────────────────────────────
  static const int pageSize              = 10;
  static const double loadMoreThreshold  = 200.0; // px dari bottom

  // ─── Asset Paths ───────────────────────────────────────
  static const String moviesJsonPath = 'assets/data/movies.json';

  // ─── Storage Keys ──────────────────────────────────────
  static const String favoriteIdsKey = 'favorite_movie_ids';
}