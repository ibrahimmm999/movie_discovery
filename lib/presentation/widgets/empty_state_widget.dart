import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';

class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String message;
  final bool isPrompt;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.message,
    this.isPrompt = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingXL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 56,
              color: isPrompt ? AppTheme.darkColor : AppTheme.primaryRedColor,
            ),
            const SizedBox(height: AppConstants.spaceM),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.darkColor,
                    height: 1.6,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}