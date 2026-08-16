import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../models/article.dart';

/// Horizontal notification-style row used on the Updates tab: a small
/// square thumbnail, a source line with a tiny logo mark, and a short
/// preview of the update text.
class UpdateListItem extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const UpdateListItem({super.key, required this.article, this.onTap});

  @override
  Widget build(BuildContext context) {
    final mark = article.source.isNotEmpty
        ? article.source.substring(0, article.source.length >= 2 ? 2 : 1)
        : '?';

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 56,
                height: 56,
                child: Image.asset(
                  article.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => Container(
                    color: AppColors.chipInactive,
                    alignment: Alignment.center,
                    child: Icon(article.placeholderIcon,
                        size: 22, color: AppColors.textSecondary),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          mark.toLowerCase(),
                          style: const TextStyle(
                              color: Colors.white, fontSize: 7, fontWeight: FontWeight.w800),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          article.source,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Inbounded a News! "${article.headline}"',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}