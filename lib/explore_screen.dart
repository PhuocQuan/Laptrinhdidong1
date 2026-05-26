import 'package:flutter/material.dart';
import 'featured_tour_api_service.dart';
import 'guide_api_service.dart';
import 'journey_api_service.dart';
import 'chat_screen.dart';
import 'choose_guide_screen.dart';
import 'featured_tours_more_screen.dart';
import 'guides_more_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'tour_detail_screen.dart';
import 'search_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  static const Color _teal = Color(0xFF2ED9B9);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textBody = Color(0xFF616161);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final Future<List<JourneyApiItem>> _journeysFuture;
  late final Future<List<GuideApiGuide>> _guidesFuture;
  late final Future<List<FeaturedTourApiItem>> _featuredToursFuture;

  @override
  void initState() {
    super.initState();
    _journeysFuture = JourneyApiService.fetchJourneys(accountId: 1);
    _guidesFuture = GuideApiService.fetchGuides();
    _featuredToursFuture = FeaturedTourApiService.fetchFeaturedTours();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Thanh trên: Explore + search
            SizedBox(
              height: 140,
              width: double.infinity,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [const Color(0xFF4FC3F7), const Color(0xFF81D4FA)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Explore',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const SearchScreen(),
                              ),
                            );
                          },
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Row(
                              children: const [
                                Icon(Icons.search, color: Color(0xFFBDBDBD), size: 20),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Hi, where do you want to explore?',
                                    style: TextStyle(fontSize: 13, color: Color(0xFF9E9E9E)),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Journeys
                    _SectionHeader(title: 'Top Journeys', action: 'SEE MORE'),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 155,
                      child: FutureBuilder<List<JourneyApiItem>>(
                        future: _journeysFuture,
                        builder: (context, snapshot) {
                          final journeys = snapshot.data;
                          final fallbackJourneys = const [
                            _JourneyApiVisual(title: 'Da Nang - Hoi An', subtitle: '3D 2N, 2 stops', price: '\$500.00', image: 'lib/media/Mask Group (1).png'),
                            _JourneyApiVisual(title: 'Thailand', subtitle: '5D 4N, 3 stops', price: '\$800.00', image: 'lib/media/Mask Group.png'),
                            _JourneyApiVisual(title: 'Korea', subtitle: '4D 3N, 2 stops', price: '\$650.00', image: 'lib/media/Mask Group (2).png'),
                          ];
                          final items = journeys != null && journeys.isNotEmpty
                              ? List<_JourneyApiVisual>.generate((journeys.length.clamp(0, 3)) as int, (index) {
                                  final journey = journeys[index];
                                  final visual = fallbackJourneys[index % fallbackJourneys.length];
                                  return _JourneyApiVisual(
                                    title: journey.title,
                                    subtitle: journey.subtitle.isEmpty ? visual.subtitle : journey.subtitle,
                                    price: '\$${journey.price.toStringAsFixed(2)}',
                                    image: journey.imagePath != null && journey.imagePath!.isNotEmpty ? journey.imagePath! : visual.image,
                                  );
                                })
                              : fallbackJourneys;

                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: items.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return _JourneyCard(
                                image: item.image,
                                title: item.title,
                                subtitle: item.subtitle,
                                price: item.price,
                                onTap: index == 0
                                    ? () {
                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) => const TourDetailScreen(),
                                          ),
                                        );
                                      }
                                    : null,
                              );
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Best Guides (grid 2x2)
                    _SectionHeader(
                      title: 'Best Guides',
                      action: 'SEE MORE',
                      onActionTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const GuidesMoreScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    FutureBuilder<List<GuideApiGuide>>(
                      future: _guidesFuture,
                      builder: (context, snapshot) {
                        final guides = snapshot.data;
                        final fallbackGuides = const [
                          _GuideApiVisual(name: 'Tuan Tran', city: 'Danang, Vietnam', rating: 4.8, image: 'lib/media/Tuan.png', highlight: true),
                          _GuideApiVisual(name: 'Emmy', city: 'Hanoi, Vietnam', rating: 4.7, image: 'lib/media/Emmy.png'),
                          _GuideApiVisual(name: 'Linh Hana', city: 'Danang, Vietnam', rating: 4.6, image: 'lib/media/Linh.png'),
                          _GuideApiVisual(name: 'Khai Ho', city: 'Ho Chi Minh, Vietnam', rating: 4.5, image: 'lib/media/Khai.png'),
                        ];
                        final items = guides != null && guides.isNotEmpty
                            ? List<_GuideApiVisual>.generate((guides.length.clamp(0, 4)) as int, (index) {
                                final guide = guides[index];
                                final visual = fallbackGuides[index % fallbackGuides.length];
                                final city = [guide.city, guide.country].whereType<String>().where((e) => e.isNotEmpty).join(', ');
                                return _GuideApiVisual(
                                  name: guide.name,
                                  city: city.isEmpty ? visual.city : city,
                                  rating: guide.rating > 0 ? guide.rating : visual.rating,
                                  image: guide.imagePath != null && guide.imagePath!.isNotEmpty ? guide.imagePath! : visual.image,
                                  highlight: visual.highlight,
                                );
                              })
                            : fallbackGuides;

                        return GridView.count(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          childAspectRatio: 0.78,
                          children: List.generate(items.length, (index) {
                            final item = items[index];
                            return _GuideCard(
                              name: item.name,
                              city: item.city,
                              rating: item.rating,
                              image: item.image,
                              highlight: item.highlight,
                              onTap: index == 0
                                  ? () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) => const ChooseGuideScreen(),
                                        ),
                                      );
                                    }
                                  : null,
                            );
                          }),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    // Top Experiences
                    _SectionHeader(title: 'Top Experiences', action: 'SEE MORE'),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 230,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: const [
                          _ExperienceCard(
                            backgroundImage: 'lib/media/Mask Group (3).png',
                            guideImage: 'lib/media/Tuan.png',
                            guideName: 'Tuan Tran',
                            title: '2 Hour Bicycle Tour exploring Hoian',
                            location: 'Hoian, Vietnam',
                          ),
                          SizedBox(width: 12),
                          _ExperienceCard(
                            backgroundImage: 'lib/media/Mask Group (4).png',
                            guideImage: 'lib/media/Linh.png',
                            guideName: 'Linh Hana',
                            title: '1 day at Bana Hill',
                            location: 'Bana, Vietnam',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Featured Tours (trước Travel News)
                    _SectionHeader(
                      title: 'Featured Tours',
                      action: 'SEE MORE',
                      onActionTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const FeaturedToursMoreScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    FutureBuilder<List<FeaturedTourApiItem>>(
                      future: _featuredToursFuture,
                      builder: (context, snapshot) {
                        final tours = snapshot.data;
                        final fallbackTours = const [
                          _FeaturedTourVisual(title: 'Da Nang - Ba Na - Hoi An', date: 'Jan 30, 2020', days: '3 days', price: '\$400.00', image: 'lib/media/Mask Group (7).png'),
                          _FeaturedTourVisual(title: 'Melbourne - Sydney', date: 'Jan 30, 2020', days: '3 days', price: '\$600.00', image: 'lib/media/Mask Group (10).png'),
                          _FeaturedTourVisual(title: 'Hanoi - Ha Long Bay', date: 'Jan 30, 2020', days: '3 days', price: '\$300.00', image: 'lib/media/Mask Group (9).png'),
                        ];
                        final items = tours != null && tours.isNotEmpty
                            ? List<_FeaturedTourVisual>.generate((tours.length.clamp(0, 3)) as int, (index) {
                                final tour = tours[index];
                                final visual = fallbackTours[index % fallbackTours.length];
                                return _FeaturedTourVisual(
                                  title: tour.title,
                                  date: tour.dateLabel.isEmpty ? visual.date : tour.dateLabel,
                                  days: tour.daysLabel.isEmpty ? visual.days : tour.daysLabel,
                                  price: '\$${tour.price.toStringAsFixed(2)}',
                                  image: tour.imagePath != null && tour.imagePath!.isNotEmpty ? tour.imagePath! : visual.image,
                                );
                              })
                            : fallbackTours;

                        return Column(
                          children: List.generate(items.length, (index) {
                            final item = items[index];
                            return Padding(
                              padding: EdgeInsets.only(bottom: index == items.length - 1 ? 0 : 12),
                              child: _FeaturedTourCard(
                                image: item.image,
                                title: item.title,
                                date: item.date,
                                days: item.days,
                                price: item.price,
                              ),
                            );
                          }),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    // Travel News
                    _SectionHeader(title: 'Travel News', action: 'SEE MORE'),
                    const SizedBox(height: 8),
                    const _NewsCard(
                      image: 'lib/media/Mask Group (5).png',
                      title: 'New Destination in Danang City',
                      time: 'Feb 5, 2020',
                    ),
                    const SizedBox(height: 12),
                    const _NewsCard(
                      image: 'lib/media/Mask Group (6).png',
                      title: '\$1 Flight Ticket',
                      time: 'Feb 5, 2020',
                    ),
                    const SizedBox(height: 12),
                    const _NewsCard(
                      image: 'lib/media/Mask Group (2).png',
                      title: 'Visit Korea in this Tet Holiday',
                      time: 'Jan 26, 2020',
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            // Bottom nav bar đơn giản
            Container(
              height: 56,
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Color(0xFFE0E0E0), width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const _BottomItem(icon: Icons.explore, label: 'Explore', active: true),
                  const _BottomItem(icon: Icons.location_on_outlined, label: 'Location'),
                  _BottomItem(
                    icon: Icons.chat_bubble_outline,
                    label: 'Chat',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ChatScreen(),
                        ),
                      );
                    },
                  ),
                  _BottomItem(
                    icon: Icons.notifications_none,
                    label: 'Notifications',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const NotificationsScreen(),
                        ),
                      );
                    },
                  ),
                  _BottomItem(
                    icon: Icons.person_outline,
                    label: 'Profile',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ProfileScreen(),
                        ),
                      );
                    },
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

class _BottomItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const _BottomItem({required this.icon, required this.label, this.active = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = active ? ExploreScreen._teal : const Color(0xFFBDBDBD);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: color, fontWeight: active ? FontWeight.w600 : FontWeight.w400),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback? onActionTap;

  const _SectionHeader({
    required this.title,
    required this.action,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: ExploreScreen._textTitle),
        ),
        GestureDetector(
          onTap: onActionTap,
          behavior: HitTestBehavior.opaque,
          child: Text(
            action,
            style: const TextStyle(fontSize: 12, color: ExploreScreen._teal, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _JourneyCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String price;
  final VoidCallback? onTap;

  const _JourneyCard({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 190,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 80,
              width: double.infinity,
              child: Image.asset(image, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ExploreScreen._textTitle),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 11, color: ExploreScreen._textBody),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    price,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ExploreScreen._teal),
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

class _GuideCard extends StatelessWidget {
  final String name;
  final String city;
  final double rating;
  final String image;
  final bool highlight;
  final VoidCallback? onTap;

  const _GuideCard({
    required this.name,
    required this.city,
    required this.rating,
    required this.image,
    this.highlight = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: highlight ? ExploreScreen._teal : Colors.transparent,
            width: highlight ? 2 : 0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: SizedBox(
                height: 90,
                width: double.infinity,
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                      const SizedBox(width: 2),
                      const Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                      const SizedBox(width: 2),
                      const Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                      const SizedBox(width: 2),
                      const Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                      const SizedBox(width: 2),
                      const Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                      const SizedBox(width: 4),
                      Text(
                        '${rating.toStringAsFixed(1)} · 127 Reviews',
                        style: const TextStyle(fontSize: 10, color: ExploreScreen._textBody),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ExploreScreen._textTitle),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.place, size: 12, color: ExploreScreen._teal),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          city,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 11, color: ExploreScreen._teal),
                        ),
                      ),
                    ],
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

class _WideCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String price;

  const _WideCard({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
            child: SizedBox(
              width: 120,
              height: double.infinity,
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 10, top: 10, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ExploreScreen._textTitle),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11, color: ExploreScreen._textBody),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      price,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ExploreScreen._teal),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  final String image;
  final String title;
  final String time;

  const _NewsCard({
    required this.image,
    required this.title,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: ExploreScreen._textTitle),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: const TextStyle(fontSize: 12, color: ExploreScreen._textBody),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            height: 120,
            width: double.infinity,
            child: Image.asset(image, fit: BoxFit.cover),
          ),
        ),
      ],
    );
  }
}

class _FeaturedTourCard extends StatelessWidget {
  final String image;
  final String title;
  final String date;
  final String days;
  final String price;

  const _FeaturedTourCard({
    required this.image,
    required this.title,
    required this.date,
    required this.days,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Stack(
              children: [
                SizedBox(
                  height: 130,
                  width: double.infinity,
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
                Positioned(
                  left: 12,
                  bottom: 10,
                  child: Row(
                    children: const [
                      Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                      Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                      Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                      Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                      Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                      SizedBox(width: 6),
                      Text(
                        '1247 likes',
                        style: TextStyle(fontSize: 11, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.favorite_border, size: 16, color: ExploreScreen._teal),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: ExploreScreen._textTitle),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 12, color: ExploreScreen._textBody),
                    const SizedBox(width: 4),
                    Text(
                      date,
                      style: const TextStyle(fontSize: 12, color: ExploreScreen._textBody),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 12, color: ExploreScreen._textBody),
                    const SizedBox(width: 4),
                    Text(
                      days,
                      style: const TextStyle(fontSize: 12, color: ExploreScreen._textBody),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    price,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: ExploreScreen._teal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  final String backgroundImage;
  final String guideImage;
  final String guideName;
  final String title;
  final String location;

  const _ExperienceCard({
    required this.backgroundImage,
    required this.guideImage,
    required this.guideName,
    required this.title,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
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
                height: 130,
                width: double.infinity,
                child: Image.asset(backgroundImage, fit: BoxFit.cover),
              ),
              Positioned(
                left: 10,
                bottom: 10,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: ExploreScreen._teal,
                    child: CircleAvatar(
                      radius: 17,
                      backgroundImage: AssetImage(guideImage),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ExploreScreen._textTitle),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.place, size: 12, color: ExploreScreen._teal),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11, color: ExploreScreen._teal),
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

class _JourneyApiVisual {
  final String title;
  final String subtitle;
  final String price;
  final String image;

  const _JourneyApiVisual({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.image,
  });
}

class _GuideApiVisual {
  final String name;
  final String city;
  final double rating;
  final String image;
  final bool highlight;

  const _GuideApiVisual({
    required this.name,
    required this.city,
    required this.rating,
    required this.image,
    this.highlight = false,
  });
}

class _FeaturedTourVisual {
  final String title;
  final String date;
  final String days;
  final String price;
  final String image;

  const _FeaturedTourVisual({
    required this.title,
    required this.date,
    required this.days,
    required this.price,
    required this.image,
  });
}
