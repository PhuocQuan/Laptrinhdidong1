import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_base.dart';

class GuideApiGuide {
  final String name;
  final String? city;
  final String? country;
  final int reviews;
  final double rating;
  final String? imagePath;

  const GuideApiGuide({
    required this.name,
    this.city,
    this.country,
    this.reviews = 0,
    this.rating = 0,
    this.imagePath,
  });
}

class GuideApiService {
  GuideApiService._();

  static const List<String> _guidePaths = [
    '/tour_guides',
    '/tour-guides',
    '/tour_guide',
    '/tour-guide',
    '/guides',
    '/guide',
  ];

  static Future<List<GuideApiGuide>> fetchGuides() async {
    Object? lastError;

    for (final path in _guidePaths) {
      try {
        final response = await http.get(
          Uri.parse('$apiBaseUrl$path'),
          headers: const {
            'Accept': 'application/json',
          },
        );

        if (response.statusCode < 200 || response.statusCode >= 300) {
          lastError = 'HTTP ${response.statusCode}';
          continue;
        }

        final decoded = jsonDecode(response.body);
        final items = _extractGuideList(decoded);
        if (items.isNotEmpty) {
          return items;
        }
      } catch (error) {
        lastError = error;
      }
    }

    throw Exception('Could not load tour guides. Last error: $lastError');
  }

  static List<GuideApiGuide> _extractGuideList(dynamic decoded) {
    final candidates = <dynamic>[];

    if (decoded is List) {
      candidates.addAll(decoded);
    } else if (decoded is Map<String, dynamic>) {
      for (final key in ['data', 'guides', 'tour_guides', 'tourGuides', 'results', 'items']) {
        final value = decoded[key];
        if (value is List) {
          candidates.addAll(value);
          break;
        }
      }
    }

    return candidates.map<GuideApiGuide?>((item) {
      if (item is String && item.trim().isNotEmpty) {
        return GuideApiGuide(name: item.trim());
      }
      if (item is! Map) return null;

      final possibleName = [
        item['name'],
        item['fullName'],
        item['full_name'],
        item['guideName'],
        item['guide_name'],
        item['tourGuideName'],
        item['tour_guide_name'],
      ];

      for (final value in possibleName) {
        if (value is String && value.trim().isNotEmpty) {
          return GuideApiGuide(
            name: value.trim(),
            city: (item['City'] ?? item['city'])?.toString(),
            country: (item['Country'] ?? item['country'])?.toString(),
            reviews: int.tryParse((item['Reviews'] ?? item['reviews'] ?? 0).toString()) ?? 0,
            rating: double.tryParse((item['Rating'] ?? item['rating'] ?? 0).toString()) ?? 0,
            imagePath: (item['ImagePath'] ?? item['imagePath'])?.toString(),
          );
        }
      }
      return null;
    }).whereType<GuideApiGuide>().toList();
  }
}
