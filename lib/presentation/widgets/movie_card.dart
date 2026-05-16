import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movie_discovery/core/constants/app_constants.dart';
import 'package:movie_discovery/core/theme/app_theme.dart';

class MovieCard extends StatelessWidget {
  final String title;
  final String posterUrl;
  final double rating;
  final String releaseYear;
  final VoidCallback onTap;
  const MovieCard({super.key, required this.title, required this.posterUrl, required this.rating, required this.releaseYear, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 140,
        child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(AppConstants.radiusM),
                                child: CachedNetworkImage(imageUrl: posterUrl,fit: BoxFit.cover, height: 180, width: 140,
                                placeholder: (context, url) => Container(color: AppTheme.whiteColor,child: const Center(child: CircularProgressIndicator(color: AppTheme.primaryBlueColor)),),
                                errorWidget: (context, url, error) => Container(color: AppTheme.whiteColor,child: const Center(child: Icon(Icons.error, color: AppTheme.primaryRedColor,)),),
                                ),
                              ),
                              Container( padding: EdgeInsets.all(AppConstants.paddingXS),
                              margin: EdgeInsets.all(AppConstants.paddingS),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(AppConstants.radiusM),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(Icons.star, color: AppTheme.gold, size: 24,),
                                  SizedBox(width: AppConstants.paddingXS,),
                                  Text(rating.toString(), style: AppTheme.primaryText.copyWith(fontSize: 14, fontWeight: AppTheme.semibold, color: AppTheme.whiteColor),),
                                ],
                              )),
                            ],
                          ),
                            SizedBox(height: AppConstants.paddingS,),
                          Padding(
                            padding:  EdgeInsets.only(left: AppConstants.paddingXS),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(title, style: AppTheme.primaryText.copyWith(fontSize: 14, fontWeight: AppTheme.semibold),overflow: TextOverflow.ellipsis,maxLines: 1,),
                                SizedBox(height: AppConstants.paddingXS,),
                                Text('($releaseYear)', style: AppTheme.primaryText.copyWith(fontSize: 14, fontWeight: AppTheme.regular, color: AppTheme.darkColor.withOpacity(0.8)),),
                              ],
                            ),
                          ),
                        ],
                      ),
      ),
    );
  }
}