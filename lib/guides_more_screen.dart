import 'package:flutter/material.dart';

import 'guide_api_service.dart';
import 'search_screen.dart';

class GuidesMoreScreen extends StatefulWidget {
  const GuidesMoreScreen({super.key});

  @override
  State<GuidesMoreScreen> createState() => _GuidesMoreScreenState();
}

class _GuidesMoreScreenState extends State<GuidesMoreScreen> {
  static const Color _teal = Color(0xFF15CDB2);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _surface = Color(0xFFF3F3F3);

  Future<List<_GuideItemData>> _loadGuides() async {
    final guides = await GuideApiService.fetchGuides();
    return List<_GuideItemData>.generate(guides.length, (index) {
      final fallback = _guideVisuals[index % _guideVisuals.length];
      return _GuideItemData(
        name: guides[index].name,
        city: fallback.city,
        imagePath: fallback.imagePath,
        reviews: fallback.reviews,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _HeroHeader(
              onBack: () => Navigator.of(context).pop(),
              onSearch: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const SearchScreen(),
                  ),
                );
              },
            ),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: FutureBuilder<List<_GuideItemData>>(
                      future: _loadGuides(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(color: _teal),
                          );
                        }

                        if (snapshot.hasError) {
                          return _GuideLoadState(
                            message: 'Could not load tour guides from API.',
                            onRetry: () => setState(() {}),
                          );
                        }

                        final guides = snapshot.data ?? const <_GuideItemData>[];
                        if (guides.isEmpty) {
                          return const _GuideLoadState(
                            message: 'No guide names were returned from API.',
                          );
                        }

                        return GridView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 38, 16, 16),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 16,
                            childAspectRatio: 0.72,
                          ),
                          itemCount: guides.length,
                          itemBuilder: (context, index) {
                            return _GuideCard(data: guides[index]);
                          },
                        );
                      },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: _PagerDots(),
                  ),
                  Container(
                    height: 34,
                    color: _surface,
                    alignment: Alignment.topCenter,
                    child: Container(
                      width: 134,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onSearch;

  const _HeroHeader({
    required this.onBack,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          height: 210,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'lib/media/Mask Group (10).png',
                fit: BoxFit.cover,
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.22),
                      Colors.black.withOpacity(0.38),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 16,
          left: 14,
          child: GestureDetector(
            onTap: onBack,
            behavior: HitTestBehavior.opaque,
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
        const Positioned(
          left: 18,
          right: 42,
          bottom: 54,
          child: Text(
            'Book your own private local\nGuide and explore the city',
            style: TextStyle(
              fontSize: 24,
              height: 1.18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: -20,
          child: GestureDetector(
            onTap: onSearch,
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: const Row(
                children: [
                  Icon(Icons.search, size: 22, color: Color(0xFF828282)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Hi, where do you want to explore?',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF8C8C8C),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GuideCard extends StatelessWidget {
  final _GuideItemData data;

  const _GuideCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  data.imagePath,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 8,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                          Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                          Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                          Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                          Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        data.reviews,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black54,
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          data.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: _GuidesMoreScreenState._textTitle,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.place, size: 18, color: _GuidesMoreScreenState._teal),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                data.city,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: _GuidesMoreScreenState._teal,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GuideLoadState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const _GuideLoadState({
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _GuidesMoreScreenState._teal,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PagerDots extends StatelessWidget {
  const _PagerDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _Dot(),
        SizedBox(width: 6),
        _Dot(active: true),
        SizedBox(width: 6),
        _Dot(),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  final bool active;

  const _Dot({this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? const Color(0xFFBDBDBD) : const Color(0xFFD7D7D7),
      ),
    );
  }
}

class _GuideItemData {
  final String name;
  final String city;
  final String imagePath;
  final String reviews;

  const _GuideItemData({
    required this.name,
    required this.city,
    required this.imagePath,
    required this.reviews,
  });
}

const List<_GuideItemData> _guideVisuals = [
  _GuideItemData(
    name: '',
    city: 'Danang, Vietnam',
    imagePath: 'lib/media/Tuan.png',
    reviews: '127 Reviews',
  ),
  _GuideItemData(
    name: '',
    city: 'Hanoi, Vietnam',
    imagePath: 'lib/media/Emmy.png',
    reviews: '89 Reviews',
  ),
  _GuideItemData(
    name: '',
    city: 'Danang, Vietnam',
    imagePath: 'lib/media/Linh.png',
    reviews: '127 Reviews',
  ),
  _GuideItemData(
    name: '',
    city: 'Ho Chi Minh, Vietnam',
    imagePath: 'lib/media/Khai.png',
    reviews: '127 Reviews',
  ),
];
