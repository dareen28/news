import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

/// Simple "coming soon" placeholder used for tabs that aren't built out
/// yet (Near Me / My Feed / Updates / Profile). Replace each usage with
/// a real screen as you build them.
class PlaceholderTab extends StatelessWidget {
  final String title;
  final IconData icon;

  const PlaceholderTab({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: AppColors.textSecondary),
            const SizedBox(height: 12),
            Text(title,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 4),
            const Text('Coming soon', style: TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
