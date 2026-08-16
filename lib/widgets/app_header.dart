import 'package:flutter/material.dart';
import '../core/app_theme.dart';

/// Shared top bar used on every tab: "Homepage · <section>" breadcrumb,
/// the italic "INBOUND / NEWS [icon]" logo, a search button, and a
/// thin divider underneath.
class AppHeader extends StatelessWidget {
  final String breadcrumb;
  final VoidCallback? onSearchTap;

  const AppHeader({super.key, required this.breadcrumb, this.onSearchTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(
                        text: 'Homepage',
                        style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                      ),
                      TextSpan(
                        text: '  ·  $breadcrumb',
                        style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'INBOUND',
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                          color: AppColors.textPrimary,
                          fontStyle: FontStyle.italic,
                          letterSpacing: 0.2,
                          height: 1.05),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'NEWS',
                          style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 20,
                              color: AppColors.textPrimary,
                              letterSpacing: 0.2,
                              height: 1.05),
                        ),
                        const SizedBox(width: 2),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.textPrimary, width: 1.4),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(Icons.image_outlined,
                              color: AppColors.textPrimary, size: 10),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: onSearchTap ?? () {},
                child: const Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(Icons.search_rounded, color: AppColors.textPrimary),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const Divider(height: 1, thickness: 1, color: AppColors.border),
      ],
    );
  }
}