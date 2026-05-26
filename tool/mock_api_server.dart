import 'dart:convert';
import 'dart:io';

const int _defaultPort = 8081;

final List<Map<String, dynamic>> _accounts = [
  {
    'id': 1,
    'firstName': 'Huynh',
    'lastName': 'Quan',
    'fullName': 'Huynh Quan',
    'email': 'huynhphuocquan2005@gmail.com',
    'phone': '+84 987 654 321',
    'role': 'traveler',
    'gender': 'Male',
    'dateOfBirth': '2005-09-01',
    'country': 'Vietnam',
    'city': 'Da Nang',
    'address': 'Lien Chieu District, Da Nang',
    'bio': 'Love travel, food tours, and discovering local experiences.',
  },
  {
    'id': 2,
    'firstName': 'Tuan',
    'lastName': 'Tran',
    'fullName': 'Tuan Tran',
    'email': 'tuantran@fellow4u.test',
    'phone': '+84 901 111 222',
    'role': 'guide',
    'gender': 'Male',
    'dateOfBirth': '1996-02-12',
    'country': 'Vietnam',
    'city': 'Da Nang',
    'address': 'Hai Chau District, Da Nang',
    'bio': 'Local guide specialized in Da Nang and Hoi An tours.',
  },
  {
    'id': 3,
    'firstName': 'Emmy',
    'lastName': '',
    'fullName': 'Emmy',
    'email': 'emmy@fellow4u.test',
    'phone': '+84 902 222 333',
    'role': 'guide',
    'gender': 'Female',
    'dateOfBirth': '1998-05-20',
    'country': 'Vietnam',
    'city': 'Hanoi',
    'address': 'Ba Dinh District, Hanoi',
    'bio': 'Food and culture guide based in Hanoi.',
  },
  {
    'id': 4,
    'firstName': 'Linh',
    'lastName': 'Hana',
    'fullName': 'Linh Hana',
    'email': 'linhhana@fellow4u.test',
    'phone': '+84 903 333 444',
    'role': 'guide',
    'gender': 'Female',
    'dateOfBirth': '1997-11-09',
    'country': 'Vietnam',
    'city': 'Da Nang',
    'address': 'Thanh Khe District, Da Nang',
    'bio': 'Nature and photography tour guide.',
  },
  {
    'id': 5,
    'firstName': 'Khai',
    'lastName': 'Ho',
    'fullName': 'Khai Ho',
    'email': 'khaiho@fellow4u.test',
    'phone': '+84 904 444 555',
    'role': 'guide',
    'gender': 'Male',
    'dateOfBirth': '1995-07-14',
    'country': 'Vietnam',
    'city': 'Ho Chi Minh',
    'address': 'District 1, Ho Chi Minh City',
    'bio': 'City explorer and history-focused tour guide.',
  },
];

final List<Map<String, dynamic>> _tourGuides = [
  {
    'id': 1,
    'accountId': 2,
    'name': 'Tuan Tran',
    'city': 'Danang, Vietnam',
    'reviews': 127,
  },
  {
    'id': 2,
    'accountId': 3,
    'name': 'Emmy',
    'city': 'Hanoi, Vietnam',
    'reviews': 89,
  },
  {
    'id': 3,
    'accountId': 4,
    'name': 'Linh Hana',
    'city': 'Danang, Vietnam',
    'reviews': 127,
  },
  {
    'id': 4,
    'accountId': 5,
    'name': 'Khai Ho',
    'city': 'Ho Chi Minh, Vietnam',
    'reviews': 127,
  },
];

final List<Map<String, dynamic>> _journeys = [
  {
    'id': 1,
    'accountId': 1,
    'title': 'Da Nang - Hoi An Discovery',
    'subtitle': '3D 2N, 2 stops',
    'price': 500.0,
    'status': 'upcoming',
    'startDate': '2026-05-02',
    'endDate': '2026-05-04',
  },
  {
    'id': 2,
    'accountId': 1,
    'title': 'Melbourne - Sydney',
    'subtitle': '3D 2N, 2 stops',
    'price': 600.0,
    'status': 'saved',
    'startDate': '2026-06-12',
    'endDate': '2026-06-14',
  },
  {
    'id': 3,
    'accountId': 2,
    'title': 'Private Da Nang Food Tour',
    'subtitle': '1D, evening route',
    'price': 120.0,
    'status': 'active',
    'startDate': '2026-04-24',
    'endDate': '2026-04-24',
  },
  {
    'id': 4,
    'accountId': 3,
    'title': 'Hanoi Old Quarter Walk',
    'subtitle': '1D cultural walk',
    'price': 95.0,
    'status': 'active',
    'startDate': '2026-04-25',
    'endDate': '2026-04-25',
  },
  {
    'id': 5,
    'accountId': 4,
    'title': 'Ba Na Hills Photo Tour',
    'subtitle': '1D photography trip',
    'price': 140.0,
    'status': 'active',
    'startDate': '2026-04-27',
    'endDate': '2026-04-27',
  },
];

Future<void> main(List<String> args) async {
  final port = args.isNotEmpty ? int.tryParse(args.first) ?? _defaultPort : _defaultPort;
  final server = await HttpServer.bind(InternetAddress.anyIPv4, port);

  stdout.writeln('Mock API server is running on http://localhost:$port');
  stdout.writeln('Available endpoints:');
  stdout.writeln('GET  /health');
  stdout.writeln('GET  /accounts');
  stdout.writeln('GET  /accounts/{id}');
  stdout.writeln('GET  /accounts/{id}/journeys');
  stdout.writeln('GET  /tour_guides');
  stdout.writeln('GET  /tour_guides/{id}');
  stdout.writeln('GET  /journeys');
  stdout.writeln('GET  /journeys/{id}');

  await for (final request in server) {
    _addCorsHeaders(request.response);

    if (request.method == 'OPTIONS') {
      request.response
        ..statusCode = HttpStatus.noContent
        ..close();
      continue;
    }

    try {
      final path = request.uri.path;

      if (request.method == 'GET' && path == '/health') {
        _writeJson(
          request.response,
          {
            'status': 'ok',
            'service': 'mock_api_server',
            'port': port,
          },
        );
        continue;
      }

      if (request.method == 'GET' && path == '/tour_guides') {
        _writeJson(request.response, {'data': _tourGuides});
        continue;
      }

      if (request.method == 'GET' && path == '/accounts') {
        _writeJson(request.response, {'data': _accounts});
        continue;
      }

      if (request.method == 'GET' && path == '/journeys') {
        final accountId = int.tryParse(request.uri.queryParameters['accountId'] ?? '');
        final journeys = accountId == null
            ? _journeys
            : _journeys.where((item) => item['accountId'] == accountId).toList();
        _writeJson(request.response, {'data': journeys});
        continue;
      }

      final accountRoute = _extractAccountRoute(path);
      if (request.method == 'GET' && accountRoute != null) {
        final account = _accounts.cast<Map<String, dynamic>?>().firstWhere(
              (item) => item?['id'] == accountRoute.accountId,
              orElse: () => null,
            );

        if (account == null) {
          _writeJson(
            request.response,
            {'message': 'Account not found'},
            statusCode: HttpStatus.notFound,
          );
          continue;
        }

        if (accountRoute.subResource == null) {
          _writeJson(request.response, account);
          continue;
        }

        if (accountRoute.subResource == 'journeys') {
          final journeys = _journeys.where((item) => item['accountId'] == accountRoute.accountId).toList();
          _writeJson(
            request.response,
            {
              'account': account,
              'data': journeys,
            },
          );
          continue;
        }
      }

      final guideId = _extractGuideId(path);
      if (request.method == 'GET' && guideId != null) {
        final guide = _tourGuides.cast<Map<String, dynamic>?>().firstWhere(
              (item) => item?['id'] == guideId,
              orElse: () => null,
            );

        if (guide == null) {
          _writeJson(
            request.response,
            {'message': 'Guide not found'},
            statusCode: HttpStatus.notFound,
          );
        } else {
          _writeJson(request.response, guide);
        }
        continue;
      }

      final journeyId = _extractJourneyId(path);
      if (request.method == 'GET' && journeyId != null) {
        final journey = _journeys.cast<Map<String, dynamic>?>().firstWhere(
              (item) => item?['id'] == journeyId,
              orElse: () => null,
            );

        if (journey == null) {
          _writeJson(
            request.response,
            {'message': 'Journey not found'},
            statusCode: HttpStatus.notFound,
          );
        } else {
          _writeJson(request.response, journey);
        }
        continue;
      }

      _writeJson(
        request.response,
        {'message': 'Route not found'},
        statusCode: HttpStatus.notFound,
      );
    } catch (error) {
      _writeJson(
        request.response,
        {
          'message': 'Internal server error',
          'error': error.toString(),
        },
        statusCode: HttpStatus.internalServerError,
      );
    }
  }
}

int? _extractGuideId(String path) {
  final segments = Uri.parse(path).pathSegments;
  if (segments.length == 2 && segments.first == 'tour_guides') {
    return int.tryParse(segments[1]);
  }
  return null;
}

_AccountRoute? _extractAccountRoute(String path) {
  final segments = Uri.parse(path).pathSegments;
  if (segments.length == 2 && segments.first == 'accounts') {
    final accountId = int.tryParse(segments[1]);
    if (accountId != null) {
      return _AccountRoute(accountId: accountId);
    }
  }
  if (segments.length == 3 && segments.first == 'accounts') {
    final accountId = int.tryParse(segments[1]);
    if (accountId != null) {
      return _AccountRoute(accountId: accountId, subResource: segments[2]);
    }
  }
  return null;
}

int? _extractJourneyId(String path) {
  final segments = Uri.parse(path).pathSegments;
  if (segments.length == 2 && segments.first == 'journeys') {
    return int.tryParse(segments[1]);
  }
  return null;
}

void _addCorsHeaders(HttpResponse response) {
  response.headers
    ..set(HttpHeaders.accessControlAllowOriginHeader, '*')
    ..set(HttpHeaders.accessControlAllowMethodsHeader, 'GET, POST, PUT, PATCH, DELETE, OPTIONS')
    ..set(HttpHeaders.accessControlAllowHeadersHeader, 'Origin, Content-Type, Accept, Authorization');
}

void _writeJson(
  HttpResponse response,
  Object body, {
  int statusCode = HttpStatus.ok,
}) {
  response
    ..statusCode = statusCode
    ..headers.contentType = ContentType.json
    ..write(jsonEncode(body))
    ..close();
}

class _AccountRoute {
  final int accountId;
  final String? subResource;

  const _AccountRoute({
    required this.accountId,
    this.subResource,
  });
}
