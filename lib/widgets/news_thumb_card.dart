import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../models/article.dart';

/// Small two-column card used in the "Other News" horizontal/grid list.
class NewsThumbCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const NewsThumbCard({super.key, required this.article, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 11,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                article.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => Container(
                  color: AppColors.chipInactive,
                  alignment: Alignment.center,
                  child: Icon(article.placeholderIcon,
                      size: 30, color: AppColors.textSecondary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            article.headline,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              height: 1.25,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            article.source,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
