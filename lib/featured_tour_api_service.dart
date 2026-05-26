import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_base.dart';

class FeaturedTourApiItem {
  final int id;
  final String title;
  final String dateLabel;
  final String daysLabel;
  final double price;
  final int likes;
  final String? imagePath;

  const FeaturedTourApiItem({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.daysLabel,
    required this.price,
    required this.likes,
    required this.imagePath,
  });
}

class FeaturedTourApiService {
  FeaturedTourApiService._();

  static Future<List<FeaturedTourApiItem>> fetchFeaturedTours() async {
    final response = await http.get(
      Uri.parse('$apiBaseUrl/featured_tours'),
      headers: const {'Accept': 'application/json'},
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to load featured tours: HTTP ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final items = (decoded['data'] as List? ?? const []);
    return items.map<FeaturedTourApiItem>((dynamic item) {
      final map = item as Map<String, dynamic>;
      return FeaturedTourApiItem(
        id: int.tryParse((map['Id'] ?? map['id'] ?? 0).toString()) ?? 0,
        title: (map['Title'] ?? map['title'] ?? '').toString(),
        dateLabel: (map['DateLabel'] ?? map['dateLabel'] ?? '').toString(),
        daysLabel: (map['DaysLabel'] ?? map['daysLabel'] ?? '').toString(),
        price: double.tryParse((map['Price'] ?? map['price'] ?? 0).toString()) ?? 0,
        likes: int.tryParse((map['Likes'] ?? map['likes'] ?? 0).toString()) ?? 0,
        imagePath: (map['ImagePath'] ?? map['imagePath'])?.toString(),
      );
    }).toList();
  }
}
