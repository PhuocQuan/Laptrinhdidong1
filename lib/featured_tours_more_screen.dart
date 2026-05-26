import 'package:flutter/material.dart';

import 'featured_tour_api_service.dart';
import 'search_screen.dart';

class FeaturedToursMoreScreen extends StatefulWidget {
  const FeaturedToursMoreScreen({super.key});

  @override
  State<FeaturedToursMoreScreen> createState() => _FeaturedToursMoreScreenState();
}

class _FeaturedToursMoreScreenState extends State<FeaturedToursMoreScreen> {
  static const Color _teal = Color(0xFF15CDB2);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textBody = Color(0xFF6C6C6C);
  static const Color _surface = Color(0xFFF3F3F3);

  late final Future<List<_TourItemData>> _toursFuture = _loadTours();
  final List<bool> _liked = [];

  Future<List<_TourItemData>> _loadTours() async {
    final tours = await FeaturedTourApiService.fetchFeaturedTours();
    final fallbackImages = const [
      'lib/media/Mask Group (5).png',
      'lib/media/Mask Group (6).png',
      'lib/media/Mask Group (7).png',
    ];
    final items = List<_TourItemData>.generate(tours.length, (index) {
      final tour = tours[index];
      return _TourItemData(
        title: tour.title,
        date: tour.dateLabel,
        days: tour.daysLabel,
        price: '\$${tour.price.toStringAsFixed(2)}',
        imagePath: tour.imagePath != null && tour.imagePath!.isNotEmpty
            ? tour.imagePath!
            : fallbackImages[index % fallbackImages.length],
      );
    });
    _liked
      ..clear()
      ..addAll(List<bool>.filled(items.length, false));
    return items;
  }

  void _toggleLike(int index) {
    setState(() {
      _liked[index] = !_liked[index];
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
            _ToursHeroHeader(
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
                    child: FutureBuilder<List<_TourItemData>>(
                      future: _toursFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(color: _teal),
                          );
                        }

                        final tours = snapshot.data ?? const <_TourItemData>[];
                        if (tours.isEmpty) {
                          return const Center(
                            child: Text(
                              'No featured tours available.',
                              style: TextStyle(fontSize: 14, color: _textBody),
                            ),
                          );
                        }

                        return ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 38, 16, 16),
                          itemBuilder: (context, index) {
                            return _TourCard(
                              data: tours[index],
                              liked: _liked[index],
                              onLikeTap: () => _toggleLike(index),
                            );
                          },
                          separatorBuilder: (_, __) => const SizedBox(height: 18),
                          itemCount: tours.length,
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

class _ToursHeroHeader extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onSearch;

  const _ToursHeroHeader({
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
            'Plenty of amazing of tours are\nwaiting for you',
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

class _TourCard extends StatelessWidget {
  final _TourItemData data;
  final bool liked;
  final VoidCallback onLikeTap;

  const _TourCard({
    required this.data,
    required this.liked,
    required this.onLikeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                height: 136,
                width: double.infinity,
                child: Image.asset(
                  data.imagePath,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 12,
                top: 10,
                child: Icon(
                  Icons.bookmark_border,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              Positioned(
                left: 14,
                bottom: 10,
                child: Row(
                  children: const [
                    Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                    Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                    Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                    Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                    Icon(Icons.star, size: 18, color: Color(0xFFFFC107)),
                    SizedBox(width: 8),
                    Text(
                      '1247 likes',
                      style: TextStyle(
                        fontSize: 12,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        data.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: _FeaturedToursMoreScreenState._textTitle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: onLikeTap,
                      behavior: HitTestBehavior.opaque,
                      child: Icon(
                        liked ? Icons.favorite : Icons.favorite_border,
                        color: _FeaturedToursMoreScreenState._teal,
                        size: 24,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 15, color: _FeaturedToursMoreScreenState._textBody),
                    const SizedBox(width: 8),
                    Text(
                      data.date,
                      style: const TextStyle(
                        fontSize: 13,
                        color: _FeaturedToursMoreScreenState._textBody,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: _FeaturedToursMoreScreenState._textBody),
                    const SizedBox(width: 8),
                    Text(
                      data.days,
                      style: const TextStyle(
                        fontSize: 13,
                        color: _FeaturedToursMoreScreenState._textBody,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      data.price,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _FeaturedToursMoreScreenState._teal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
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

class _TourItemData {
  final String title;
  final String date;
  final String days;
  final String price;
  final String imagePath;

  const _TourItemData({
    required this.title,
    required this.date,
    required this.days,
    required this.price,
    required this.imagePath,
  });
}
