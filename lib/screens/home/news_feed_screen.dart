import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../data/dummy_data.dart';
import '../../models/article.dart';
import '../../widgets/app_header.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/featured_news_card.dart';
import '../../widgets/news_thumb_card.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  static const _categories = ['General', 'Health', 'Finance'];
  String _selected = 'General';

  @override
  Widget build(BuildContext context) {
    final items = articlesFor(_selected);
    final featured = items.isNotEmpty ? items.first : null;
    final others = items.length > 1 ? items.sublist(1) : <Article>[];
    final sectionTitle = _selected == 'General' ? 'Inbound Now!' : 'Breaking News!';

    return SafeArea(
      child: Column(
        children: [
          AppHeader(breadcrumb: _selected),
          const SizedBox(height: 14),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                final c = _categories[i];
                return CategoryChip(
                  label: c,
                  selected: c == _selected,
                  onTap: () => setState(() => _selected = c),
                );
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              children: [
                // Promo-style hero (has a CTA, e.g. the Health check card)
                // carries its own branding on the photo, so no title goes
                // above it — the section title moves below instead.
                if (featured != null && featured.ctaText == null) ...[
                  Text(
                    sectionTitle,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.primary),
                  ),
                  const SizedBox(height: 12),
                ],
                if (featured != null) FeaturedNewsCard(article: featured, onTap: () {}),
                if (others.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  Text(
                    (featured != null && featured.ctaText != null) ? sectionTitle : 'Other News:',
                    style: TextStyle(
                        fontSize: (featured != null && featured.ctaText != null) ? 22 : 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary),
                  ),
                  const SizedBox(height: 12),
                  // A single "other" article gets the same wide treatment
                  // as the hero card; two or more fall back to a compact
                  // 2-column grid (matches the General tab).
                  if (others.length == 1)
                    FeaturedNewsCard(article: others.first, onTap: () {})
                  else
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.82,
                      children: others
                          .map((a) => NewsThumbCard(article: a, onTap: () {}))
                          .toList(),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}