import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/app_header.dart';
import '../../widgets/featured_news_card.dart';

class MyForumTab extends StatelessWidget {
  const MyForumTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const AppHeader(breadcrumb: 'My Forum'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              children: [
                const Text(
                  'My Forum',
                  style: TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.primary),
                ),
                const SizedBox(height: 14),
                for (final a in kMyForumArticles) ...[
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