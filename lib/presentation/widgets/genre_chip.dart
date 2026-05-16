import 'package:flutter/material.dart';
import 'package:movie_discovery/core/constants/app_constants.dart';
import 'package:movie_discovery/core/theme/app_theme.dart';

class GenreChip extends StatelessWidget {
  final String genre;
  const GenreChip({super.key, required this.genre});

  @override
  Widget build(BuildContext context) {
    return Container(
                            // margin: EdgeInsets.only(right: AppConstants.paddingM, bottom: AppConstants.paddingM),
                            padding: EdgeInsets.symmetric(horizontal: AppConstants.paddingM, vertical: AppConstants.paddingXS),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryBlueColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(AppConstants.radiusM),
                            ),
                            child: Text(genre, style: AppTheme.primaryText.copyWith(fontSize: 12, fontWeight: AppTheme.semibold, color: AppTheme.primaryBlueColor),),
                                                    );
  }
}