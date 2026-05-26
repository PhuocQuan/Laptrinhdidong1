import 'package:flutter/foundation.dart';

String get apiBaseUrl {
  const configuredBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );
  if (configuredBaseUrl.isNotEmpty) {
    return configuredBaseUrl;
  }
  return kIsWeb ? 'http://localhost:8082' : 'http://10.0.2.2:8082';
}
