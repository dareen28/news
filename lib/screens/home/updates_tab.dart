import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/app_header.dart';
import '../../widgets/update_list_item.dart';

class UpdatesTab extends StatelessWidget {
  const UpdatesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const AppHeader(breadcrumb: 'Updates'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              children: [
                const Text(
                  'Updates',
                  style: TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.primary),
                ),
                const SizedBox(height: 8),
                for (final a in kUpdateArticles) UpdateListItem(article: a, onTap: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}