import 'package:flutter/material.dart';

class TourDetailScreen extends StatelessWidget {
  const TourDetailScreen({super.key});

  static const Color _teal = Color(0xFF2ED9B9);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textBody = Color(0xFF616161);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Ảnh lớn phía trên + nút back/share
            SizedBox(
              height: 220,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      'lib/media/Mask Group (1).png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: _circleIconButton(
                      context,
                      icon: Icons.arrow_back_ios_new,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Row(
                      children: [
                        _circleIconButton(context, icon: Icons.favorite_border),
                        const SizedBox(width: 8),
                        _circleIconButton(
                          context,
                          icon: Icons.share,
                          onTap: () => _showShareSheet(context),
                        ),
                        const SizedBox(width: 8),
                        _circleIconButton(context, icon: Icons.more_vert),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Nội dung cuộn được
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Da Nang - Ba Na - Hoi An',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: _textTitle,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Da Nang, Vietnam',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _textBody,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '3 days, 2 nights',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _textBody,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            Text(
                              '\$400.00',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: _teal,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              '\$450.00',
                              style: TextStyle(
                                fontSize: 12,
                                color: _textBody,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: const [
                        Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                        Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                        Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                        Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                        Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                        SizedBox(width: 4),
                        Text(
                          '146 Reviews',
                          style: TextStyle(fontSize: 12, color: _textBody),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: const [
                        Text(
                          'Provider ',
                          style: TextStyle(fontSize: 12, color: _textBody),
                        ),
                        Text(
                          'dulichtviet',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _teal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Summary card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Summary',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: _textTitle,
                            ),
                          ),
                          SizedBox(height: 8),
                          _SummaryRow(label: 'Itinerary', value: 'Da Nang - Ba Na - Hoi An'),
                          _SummaryRow(label: 'Duration', value: '2 days, 2 nights'),
                          _SummaryRow(label: 'Departure Date', value: 'Feb 12'),
                          _SummaryRow(label: 'Departure Place', value: 'Ho Chi Minh'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Schedule
                    const Text(
                      'Schedule',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _textTitle,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: _teal,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Text(
                            'Day 1',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Text(
                            'Day 2',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: _textBody,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Ho Chi Minh - Da Nang',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _textTitle,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const _TimelineItem(
                      time: '6:00AM',
                      title: 'Ho Chi Minh City',
                      description:
                          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. '
                          'Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, '
                          'when an unknown printer took a galley of type and scrambled it.',
                    ),
                    const _TimelineItem(
                      time: '10:00AM',
                      title: 'Da Nang City',
                      description:
                          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. '
                          'Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, '
                          'when an unknown printer took a galley of type and scrambled it.',
                    ),
                    const _TimelineItem(
                      time: '1:00PM',
                      title: 'Ba Na Hills',
                      description:
                          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. '
                          'Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, '
                          'when an unknown printer took a galley of type and scrambled it.',
                    ),
                    const _TimelineItem(
                      time: '8:00PM',
                      title: 'Hoi An',
                      description:
                          'Lorem Ipsum is simply dummy text of the printing and typesetting industry. '
                          'Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, '
                          'when an unknown printer took a galley of type and scrambled it.',
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Price',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _textTitle,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                      ),
                      child: Column(
                        children: const [
                          _PriceRow(label: 'Adult (>10 years old)', value: '\$400.00'),
                          Divider(height: 1, color: Color(0xFFE0E0E0)),
                          _PriceRow(label: 'Child (5 - 10 years old)', value: '\$320.00'),
                          Divider(height: 1, color: Color(0xFFE0E0E0)),
                          _PriceRow(label: 'Child (<5 years old)', value: 'Free'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
            // Nút BOOK THIS TOUR
            Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Color(0xFFE0E0E0), width: 1)),
                color: Colors.white,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'BOOK THIS TOUR',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleIconButton(BuildContext context,
      {required IconData icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: Colors.black87),
      ),
    );
  }

  void _showShareSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black38,
      isScrollControlled: true,
      builder: (ctx) {
        return GestureDetector(
          onTap: () => Navigator.of(ctx).pop(),
          child: Container(
            color: Colors.transparent,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Share on',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: _textTitle,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          _ShareIcon(label: 'Facebook', color: Color(0xFF1877F2), icon: Icons.facebook),
                          _ShareIcon(label: 'Google', color: Color(0xFFDB4437), icon: Icons.g_mobiledata),
                          _ShareIcon(label: 'Kakao Talk', color: Color(0xFFFFE812), icon: Icons.chat_bubble_outline),
                          _ShareIcon(label: 'Whatsapp', color: Color(0xFF25D366), icon: Icons.chat),
                          _ShareIcon(label: 'Twitter', color: Color(0xFF1DA1F2), icon: Icons.alternate_email),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Divider(height: 1, color: Color(0xFFE0E0E0)),
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: _teal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ShareIcon extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;

  const _ShareIcon({
    required this.label,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 24, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: TourDetailScreen._textBody,
          ),
        ),
      ],
    );
  }
}


class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: TourDetailScreen._textBody,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: TourDetailScreen._textTitle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String time;
  final String title;
  final String description;

  const _TimelineItem({
    required this.time,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: TourDetailScreen._teal,
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 2,
                height: 50,
                color: const Color(0xFFE0E0E0),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: TourDetailScreen._teal,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: TourDetailScreen._textTitle,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.4,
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

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;

  const _PriceRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: TourDetailScreen._textTitle,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: TourDetailScreen._textTitle,
            ),
          ),
        ],
      ),
    );
  }
}

