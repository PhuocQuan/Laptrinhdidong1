import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_base.dart';

class JourneyApiItem {
  final int id;
  final int? accountId;
  final String title;
  final String subtitle;
  final double price;
  final String status;
  final String? daysLabel;
  final String? imagePath;

  const JourneyApiItem({
    required this.id,
    required this.accountId,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.status,
    required this.daysLabel,
    required this.imagePath,
  });
}

class JourneyApiService {
  JourneyApiService._();

  static Future<List<JourneyApiItem>> fetchJourneys({int? accountId}) async {
    final uri = Uri.parse('$apiBaseUrl/journeys').replace(
      queryParameters: accountId == null ? null : {'accountId': '$accountId'},
    );
    final response = await http.get(uri, headers: const {'Accept': 'application/json'});
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to load journeys: HTTP ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final items = (decoded['data'] as List? ?? const []);
    return items.map<JourneyApiItem>((dynamic item) {
      final map = item as Map<String, dynamic>;
      return JourneyApiItem(
        id: int.tryParse((map['Id'] ?? map['id'] ?? 0).toString()) ?? 0,
        accountId: int.tryParse((map['AccountId'] ?? map['accountId'] ?? '').toString()),
        title: (map['Title'] ?? map['title'] ?? '').toString(),
        subtitle: (map['Subtitle'] ?? map['subtitle'] ?? '').toString(),
        price: double.tryParse((map['Price'] ?? map['price'] ?? 0).toString()) ?? 0,
        status: (map['Status'] ?? map['status'] ?? '').toString(),
        daysLabel: (map['DaysLabel'] ?? map['daysLabel'])?.toString(),
        imagePath: (map['ImagePath'] ?? map['imagePath'])?.toString(),
      );
    }).toList();
  }
}
