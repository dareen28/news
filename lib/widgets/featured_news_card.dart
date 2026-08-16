import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../models/article.dart';

/// The large hero card at the top of a news feed.
///
/// Two layouts, auto-selected by [Article.ctaText]:
/// - Regular article (ctaText == null): photo on top, white area below
///   with the headline (e.g. the Manila traffic story).
/// - Promo article (ctaText != null): headline + CTA are overlaid
///   directly on the photo with a dark gradient, and the top-left badge
///   is the two-line brand tag ("INBOUND NEWS [icon]" / "Health Check!")
///   instead of a source name.
class FeaturedNewsCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const FeaturedNewsCard({super.key, required this.article, this.onTap});

  bool get _isPromo => article.overlay;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: _isPromo ? _buildPromo() : _buildRegular(),
      ),
    );
  }

  // ---- Regular style: photo, then white area with the headline. ----
  Widget _buildRegular() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 16 / 10,
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Stack(
              fit: StackFit.expand,
              children: [
                _photo(),
                Positioned.fill(child: _bottomGradient()),
                Positioned(left: 10, top: 10, child: _SourceBadge(source: article.source)),
                Positioned(left: 12, bottom: 10, child: _timeText()),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Text(
            article.headline,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              height: 1.3,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  // ---- Promo style: everything overlaid on the photo. ----
  Widget _buildPromo() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _photo(),
            // Stronger / taller gradient so a few lines of overlaid text
            // stay readable at the bottom of the photo.
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.35),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.75),
                    ],
                    stops: const [0.0, 0.35, 1.0],
                  ),
                ),
              ),
            ),
            Positioned(left: 12, top: 12, child: _PromoBrandBadge(source: article.source)),
            Positioned(
              right: 12,
              top: 12,
              child: _timeText(),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    article.headline,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  if (article.ctaText != null) ...[
                    const SizedBox(height: 6),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          article.ctaText!,
                          style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.arrow_forward_rounded,
                            size: 13, color: Colors.white70),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _photo() {
    return Image.asset(
      article.imagePath,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => Container(
        color: AppColors.chipInactive,
        alignment: Alignment.center,
        child: Icon(article.placeholderIcon, size: 56, color: AppColors.textSecondary),
      ),
    );
  }

  Widget _bottomGradient() {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.45)],
          stops: const [0.6, 1.0],
        ),
      ),
    );
  }

  Widget _timeText() {
    return Text(
      article.timeAgo,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 11,
        fontWeight: FontWeight.w500,
        shadows: [Shadow(color: Colors.black45, blurRadius: 3)],
      ),
    );
  }
}

/// Regular badge: small colored dot with the source's first word + full
/// source name, e.g. a red "cnn" dot + "CNN Philippines" — directly on
/// the photo, no background box.
class _SourceBadge extends StatelessWidget {
  final String source;
  const _SourceBadge({required this.source});

  @override
  Widget build(BuildContext context) {
    final words = source.split(' ');
    final mark = words.first.length <= 4 ? words.first : words.first.substring(0, 3);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(
            mark.toLowerCase(),
            style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          source,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            shadows: [Shadow(color: Colors.black45, blurRadius: 3)],
          ),
        ),
      ],
    );
  }
}

/// Promo badge: two-line brand tag — "INBOUND NEWS [icon]" then the
/// subtitle (e.g. "Health Check!"), split from a source string like
/// "Inbound News · Health Check".
class _PromoBrandBadge extends StatelessWidget {
  final String source;
  const _PromoBrandBadge({required this.source});

  @override
  Widget build(BuildContext context) {
    final parts = source.split('·').map((s) => s.trim()).toList();
    final brand = parts.isNotEmpty ? parts.first.toUpperCase() : 'INBOUND NEWS';
    final brandWords = brand.split(' ');
    final firstWord = brandWords.isNotEmpty ? brandWords.first : brand;
    final restWords = brandWords.length > 1 ? brandWords.sublist(1).join(' ') : '';
    final subtitle = parts.length > 1 ? '${parts[1]}!' : null;

    const shadow = [Shadow(color: Colors.black45, blurRadius: 3)];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Line 1: "INBOUND" — italic, same as the page header logo.
        Text(
          firstWord,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
            letterSpacing: 0.2,
            height: 1.05,
            shadows: shadow,
          ),
        ),
        // Line 2: "NEWS [icon]" — bold, icon glued right after the word.
        if (restWords.isNotEmpty)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                restWords,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.2,
                  height: 1.05,
                  shadows: shadow,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1.3),
                  borderRadius: BorderRadius.circular(3),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.image_outlined, color: Colors.white, size: 10),
              ),
            ],
          ),
        if (subtitle != null)
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              shadows: shadow,
            ),
          ),
      ],
    );
  }
}