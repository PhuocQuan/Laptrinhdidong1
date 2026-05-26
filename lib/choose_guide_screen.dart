import 'package:flutter/material.dart';
import 'trip_information_screen.dart';

class ChooseGuideScreen extends StatelessWidget {
  const ChooseGuideScreen({super.key});

  static const Color teal = Color(0xFF2ED9B9);
  static const Color textTitle = Color(0xFF212121);
  static const Color textBody = Color(0xFF616161);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _Header(),
              _IntroSection(),
              _VideoSection(),      // chỉ là hình + nút play
              _PricingSection(),
              _ExperiencesSection(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: _ReviewsSection(),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 220,
          width: double.infinity,
          child: Image.asset(
            'lib/media/Mask Group (15).png',
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.black87),
            ),
          ),
        ),
        Positioned(
          left: 24,
          bottom: 20,
          right: 24,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 28,
                      backgroundImage: AssetImage('lib/media/Tuan.png'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Tuan Tran',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '4.8 · 127 Reviews',
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const TripInformationScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ChooseGuideScreen.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 0,
                ),
                child: const Text(
                  'CHOOSE THIS GUIDE',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IntroSection extends StatelessWidget {
  const _IntroSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.star, size: 16, color: Color(0xFFFFC107)),
                  Icon(Icons.star, size: 16, color: Color(0xFFFFC107)),
                  Icon(Icons.star, size: 16, color: Color(0xFFFFC107)),
                  Icon(Icons.star, size: 16, color: Color(0xFFFFC107)),
                  Icon(Icons.star, size: 16, color: Color(0xFFFFC107)),
                  SizedBox(width: 6),
                  Text(
                    '127 Reviews',
                    style: TextStyle(fontSize: 13, color: ChooseGuideScreen.textBody),
                  ),
                ],
              ),
              Row(
                children: const [
                  Icon(Icons.place, size: 14, color: ChooseGuideScreen.teal),
                  SizedBox(width: 4),
                  Text(
                    'Danang, Vietnam',
                    style: TextStyle(fontSize: 13, color: ChooseGuideScreen.teal),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: const [
              _ChipLabel(text: 'Vietnamese'),
              _ChipLabel(text: 'English'),
              _ChipLabel(text: 'Korean'),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Short introduction',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: ChooseGuideScreen.textTitle,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it.',
            style: TextStyle(fontSize: 13, color: ChooseGuideScreen.textBody, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _VideoSection extends StatelessWidget {
  const _VideoSection();

  @override
  Widget build(BuildContext context) {
    // CHỈ LÀ HÌNH + ICON PLAY, KHÔNG PHẢI VIDEO THẬT
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              height: 180,
              width: double.infinity,
              child: Image.asset(
                'lib/media/Mask Group (11).png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned.fill(
            child: Center(
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  size: 34,
                  color: ChooseGuideScreen.teal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PricingSection extends StatelessWidget {
  const _PricingSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Pricing',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: ChooseGuideScreen.textTitle,
            ),
          ),
          SizedBox(height: 10),
          _PriceRow(label: '1 - 3 Travelers', price: '\$10/hour'),
          _PriceRow(label: '4 - 6 Travelers', price: '\$14/hour'),
          _PriceRow(label: '7 - 9 Travelers', price: '\$17/hour'),
        ],
      ),
    );
  }
}

class _ExperiencesSection extends StatelessWidget {
  const _ExperiencesSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Experiences',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: ChooseGuideScreen.textTitle,
            ),
          ),
          const SizedBox(height: 12),
          const _GuideExperienceCard(
            largeImage: 'lib/media/Mask Group (3).png',
            title: '2 Hour Bicycle Tour exploring Hoian',
            location: 'Hoian, Vietnam',
            date: 'Jan 25, 2020',
            likes: '1243 Likes',
          ),
          const SizedBox(height: 12),
          const _GuideExperienceCard(
            largeImage: 'lib/media/Mask Group (12).png',
            title: 'Food tour in Danang',
            location: 'Danang, Vietnam',
            date: 'Jan 20, 2020',
            likes: '234 Likes',
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 70,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                _SmallPhoto(image: 'lib/media/Mask Group (13).png'),
                SizedBox(width: 8),
                _SmallPhoto(image: 'lib/media/Mask Group (14).png'),
                SizedBox(width: 8),
                _SmallPhoto(image: 'lib/media/Mask Group (15).png'),
                SizedBox(width: 8),
                _SmallPhoto(image: 'lib/media/Mask Group (11).png'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChipLabel extends StatelessWidget {
  final String text;
  const _ChipLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F7FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: ChooseGuideScreen.teal),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String price;
  const _PriceRow({required this.label, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 13, color: ChooseGuideScreen.textBody)),
          Text(price, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: ChooseGuideScreen.textTitle)),
        ],
      ),
    );
  }
}

class _GuideExperienceCard extends StatelessWidget {
  final String largeImage;
  final String title;
  final String location;
  final String date;
  final String likes;

  const _GuideExperienceCard({
    required this.largeImage,
    required this.title,
    required this.location,
    required this.date,
    required this.likes,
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
            child: SizedBox(
              height: 130,
              width: double.infinity,
              child: Image.asset(largeImage, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: ChooseGuideScreen.textTitle,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.place, size: 12, color: ChooseGuideScreen.teal),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: ChooseGuideScreen.teal,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      date,
                      style: const TextStyle(
                        fontSize: 12,
                        color: ChooseGuideScreen.textBody,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.favorite_border,
                          size: 14,
                          color: ChooseGuideScreen.teal,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          likes,
                          style: const TextStyle(
                            fontSize: 12,
                            color: ChooseGuideScreen.textBody,
                          ),
                        ),
                      ],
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

class _SmallPhoto extends StatelessWidget {
  final String image;
  const _SmallPhoto({required this.image});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: 80,
        height: 70,
        child: Image.asset(image, fit: BoxFit.cover),
      ),
    );
  }
}

class _ReviewsSection extends StatelessWidget {
  const _ReviewsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _ReviewsHeader(),
        SizedBox(height: 12),
        _ReviewCard(
          avatar: 'lib/media/pena.png',
          name: 'Pena Valdez',
          date: 'Jan 22, 2020',
          text:
              'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
        ),
        SizedBox(height: 12),
        _ReviewCard(
          avatar: 'lib/media/daehyun.png',
          name: 'Daehyun',
          date: 'Jan 22, 2020',
          text:
              'Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for "lorem ipsum".',
        ),
        SizedBox(height: 12),
        _ReviewCard(
          avatar: 'lib/media/burns marks.png',
          name: 'Burns Marks',
          date: 'Jan 22, 2020',
          text:
              'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form.',
        ),
      ],
    );
  }
}

class _ReviewsHeader extends StatelessWidget {
  const _ReviewsHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          'Reviews',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: ChooseGuideScreen.textTitle),
        ),
        Text(
          'SEE MORE',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: ChooseGuideScreen.teal),
        ),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String avatar;
  final String name;
  final String date;
  final String text;

  const _ReviewCard({
    required this.avatar,
    required this.name,
    required this.date,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 18,
          backgroundImage: AssetImage(avatar),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ChooseGuideScreen.textTitle),
                  ),
                  Text(
                    date,
                    style: const TextStyle(fontSize: 11, color: ChooseGuideScreen.textBody),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                text,
                style: const TextStyle(fontSize: 13, color: ChooseGuideScreen.textBody, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }
}