import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/app_header.dart';
import '../../widgets/featured_news_card.dart';

class NearMeTab extends StatelessWidget {
  const NearMeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const AppHeader(breadcrumb: 'Near Me'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              children: [
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 1.4),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Icons.near_me_rounded,
                          color: AppColors.primary, size: 16),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '2629 Severino Reyes Street',
                            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                          ),
                          Text(
                            'Manila City, North',
                            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                for (final a in kNearMeArticles) ...[
                  FeaturedNewsCard(article: a, onTap: () {}),
                  const SizedBox(height: 18),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}