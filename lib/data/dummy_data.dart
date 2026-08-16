import 'package:flutter/material.dart';
import '../models/article.dart';

/// Placeholder feed data. Swap this out for a real API call later —
/// screens already read from here.
///
/// Each `imagePath` points to assets/images/<file>.jpg. If a file is
/// missing, the card falls back to a colored icon automatically — see
/// the chat instructions for which free-stock search term to use for
/// each file on Pexels.

// ---- Home tabs: General / Health / Finance ----
const List<Article> kAllArticles = [
  Article(
    id: 'g1',
    category: 'General',
    source: 'CNN Philippines',
    headline:
    "Traffic in Philippines' Capital City of Manila Worsens Despite Measures to Ease Congestion",
    timeAgo: '10 minutes ago',
    imagePath: 'assets/images/manila_traffic.jpg',
    placeholderIcon: Icons.traffic_rounded,
  ),
  Article(
    id: 'g2',
    category: 'General',
    source: 'The Science Endeavors',
    headline: 'NASA Launches Spacecraft to Study the Sun\'s Atmosphere',
    timeAgo: '1 hour ago',
    imagePath: 'assets/images/nasa_sun.jpg',
    placeholderIcon: Icons.wb_sunny_rounded,
  ),
  Article(
    id: 'g3',
    category: 'General',
    source: 'Philippine Star',
    headline: 'Major Infrastructure Projects in the Philippines, on its gear',
    timeAgo: '2 hours ago',
    imagePath: 'assets/images/infrastructure.jpg',
    placeholderIcon: Icons.location_city_rounded,
  ),
  Article(
    id: 'h1',
    category: 'Health',
    source: 'Inbound News · Health Check',
    headline: 'ON-SITE Coronavirus Screening, now in health centers near YOU!',
    timeAgo: '30 minutes ago',
    ctaText: 'Click here to know more about it',
    imagePath: 'assets/images/covid_screening.jpg',
    placeholderIcon: Icons.health_and_safety_rounded,
    overlay: true,
  ),
  Article(
    id: 'h2',
    category: 'Health',
    source: 'Miracles in Science',
    headline: 'Breaking News: New Discovery Could Change How We Treat Colds',
    timeAgo: '45 minutes ago',
    imagePath: 'assets/images/science_lab.jpg',
    placeholderIcon: Icons.science_rounded,
  ),
  Article(
    id: 'f1',
    category: 'Finance',
    source: 'Manila Business Weekly',
    headline: 'Peso Strengthens Against Dollar Amid Positive Trade Reports',
    timeAgo: '20 minutes ago',
    imagePath: 'assets/images/finance_chart.jpg',
    placeholderIcon: Icons.trending_up_rounded,
  ),
  Article(
    id: 'f2',
    category: 'Finance',
    source: 'Market Watch PH',
    headline: 'Local Startups See Record Funding in Q3 Despite Global Slowdown',
    timeAgo: '3 hours ago',
    imagePath: 'assets/images/startup_team.jpg',
    placeholderIcon: Icons.rocket_launch_rounded,
  ),
];

List<Article> articlesFor(String category) =>
    kAllArticles.where((a) => a.category == category).toList();

// ---- Near Me tab ----
const List<Article> kNearMeArticles = [
  Article(
    id: 'n1',
    category: 'NearMe',
    source: 'Manila Times',
    headline:
    "Contenders vie for control of Manila's barangays in closely watched election - COMELEC",
    timeAgo: '20 minutes ago',
    imagePath: 'assets/images/nearme_election.jpg',
    placeholderIcon: Icons.how_to_vote_rounded,
  ),
  Article(
    id: 'n2',
    category: 'NearMe',
    source: 'Inbound News · Local Updates',
    headline: 'You can help you fellow ka-barangay with advocating for local reforms',
    timeAgo: '1 hour ago',
    imagePath: 'assets/images/nearme_community.jpg',
    placeholderIcon: Icons.groups_rounded,
    overlay: true,
  ),
];

// ---- My Forum tab ----
const List<Article> kMyForumArticles = [
  Article(
    id: 'mf1',
    category: 'MyForum',
    source: 'Rappler',
    headline:
    "Philippines' military conducts successful operations against Islamist extremist groups",
    timeAgo: '2 hours ago',
    imagePath: 'assets/images/forum_military.jpg',
    placeholderIcon: Icons.shield_rounded,
  ),
  Article(
    id: 'mf2',
    category: 'MyForum',
    source: 'Sunrise Scoops',
    headline:
    'Leading tech company unveils latest innovation in artificial intelligence (A1) - Takeaways',
    timeAgo: '8 hours ago',
    imagePath: 'assets/images/forum_ai.jpg',
    placeholderIcon: Icons.memory_rounded,
  ),
];

// ---- Updates tab (reuses the My Forum items as the source of the
// notification-style list; swap for a real "activity" feed later) ----
List<Article> get kUpdateArticles => kMyForumArticles;