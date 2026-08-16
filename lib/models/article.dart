import 'package:flutter/material.dart';

/// A single news article / feed item.
class Article {
  final String id;
  final String category; // General / Health / Finance / NearMe / MyForum...
  final String source;
  final String headline;
  final String timeAgo;
  final String? ctaText; // e.g. "Click here to know more about it"
  final String imagePath; // e.g. 'assets/images/manila_traffic.jpg'
  final IconData placeholderIcon; // used only if the image fails to load

  /// When true, the headline (and CTA, if any) is drawn directly on top
  /// of the photo with a dark gradient, and the badge becomes the
  /// 3-line "INBOUND / NEWS [icon] / <subtitle>" brand tag instead of a
  /// plain source name. Used for promo-style cards.
  final bool overlay;

  const Article({
    required this.id,
    required this.category,
    required this.source,
    required this.headline,
    required this.timeAgo,
    required this.imagePath,
    required this.placeholderIcon,
    this.ctaText,
    this.overlay = false,
  });
}