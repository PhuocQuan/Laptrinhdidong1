import 'package:flutter/material.dart';

class SearchResultsScreen extends StatelessWidget {
  const SearchResultsScreen({super.key});

  static const Color _teal = Color(0xFF2ED9B9);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textBody = Color(0xFF616161);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.close, size: 22, color: Colors.black87),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: const [
                          Expanded(
                            child: Text(
                              'Danang, Vietnam',
                              style: TextStyle(
                                fontSize: 14,
                                color: SearchResultsScreen._textTitle,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Icon(Icons.search, size: 20, color: SearchResultsScreen._textBody),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _showFilters(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                      ),
                      child: const Icon(
                        Icons.tune,
                        size: 18,
                        color: SearchResultsScreen._textBody,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Guides in Danang
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Guides in Danang',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: SearchResultsScreen._textTitle,
                          ),
                        ),
                        Text(
                          'SEE MORE',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: SearchResultsScreen._teal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: 0.8,
                      children: const [
                        _GuideResultCard(
                          name: 'Jonson',
                          city: 'Danang, Vietnam',
                          image: 'lib/media/Jonson.png',
                        ),
                        _GuideResultCard(
                          name: 'Henry',
                          city: 'Danang, Vietnam',
                          image: 'lib/media/Henry.png',
                        ),
                        _GuideResultCard(
                          name: 'Matt',
                          city: 'Danang, Vietnam',
                          image: 'lib/media/Matt.png',
                        ),
                        _GuideResultCard(
                          name: 'Kim Jun',
                          city: 'Danang, Vietnam',
                          image: 'lib/media/KimJun.png',
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Tours in Danang
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Tours in Danang',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: SearchResultsScreen._textTitle,
                          ),
                        ),
                        Text(
                          'SEE MORE',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: SearchResultsScreen._teal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const _TourResultCard(
                      image: 'lib/media/Mask Group (7).png',
                      title: 'Da Nang - Ba Na - Hoi An',
                      date: 'Jan 30, 2020',
                      days: '3 days',
                      price: '\$400.00',
                    ),
                    const SizedBox(height: 12),
                    const _TourResultCard(
                      image: 'lib/media/Mask Group (5).png',
                      title: 'Melbourne - Sydney',
                      date: 'Jan 30, 2020',
                      days: '3 days',
                      price: '\$800.00',
                    ),
                    const SizedBox(height: 12),
                    const _TourResultCard(
                      image: 'lib/media/Mask Group (6).png',
                      title: 'Hanoi - Ha Long Bay',
                      date: 'Jan 30, 2020',
                      days: '3 days',
                      price: '\$300.00',
                    ),
                    const SizedBox(height: 12),
                    const _TourResultCard(
                      image: 'lib/media/Mask Group (7).png',
                      title: 'Da Nang - Ba Na - Hoi An',
                      date: 'Jan 30, 2020',
                      days: '3 days',
                      price: '\$400.00',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showFilters(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return const _FilterSheet();
    },
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet();

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  bool _guidesTab = true;
  DateTime? _date;
  final Set<String> _languages = {};

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      setState(() {
        _date = picked;
      });
    }
  }

  String get _dateText {
    if (_date == null) return 'mm/dd/yy';
    return '${_date!.month.toString().padLeft(2, '0')}/${_date!.day.toString().padLeft(2, '0')}/${_date!.year.toString().substring(2)}';
  }

  void _toggleLanguage(String lang) {
    setState(() {
      if (_languages.contains(lang)) {
        _languages.remove(lang);
      } else {
        _languages.add(lang);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        color: Colors.black26,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: const Icon(Icons.close, size: 20, color: Colors.black87),
                      ),
                      const Text(
                        'Filters',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: SearchResultsScreen._textTitle,
                        ),
                      ),
                      const SizedBox(width: 20),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _guidesTab = true;
                            });
                          },
                          child: Container(
                            height: 34,
                            decoration: BoxDecoration(
                              color: _guidesTab
                                  ? SearchResultsScreen._teal
                                  : const Color(0xFFF5F5F5),
                              borderRadius: const BorderRadius.horizontal(
                                left: Radius.circular(18),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Guides',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: _guidesTab ? Colors.white : SearchResultsScreen._textBody,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _guidesTab = false;
                            });
                          },
                          child: Container(
                            height: 34,
                            decoration: BoxDecoration(
                              color: !_guidesTab
                                  ? SearchResultsScreen._teal
                                  : const Color(0xFFF5F5F5),
                              borderRadius: const BorderRadius.horizontal(
                                right: Radius.circular(18),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Tours',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: !_guidesTab ? Colors.white : SearchResultsScreen._textBody,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Date',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: SearchResultsScreen._textTitle,
                    ),
                  ),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: _pickDate,
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today_outlined,
                              size: 18, color: SearchResultsScreen._textBody),
                          const SizedBox(width: 6),
                          Text(
                            _dateText,
                            style: const TextStyle(
                              fontSize: 14,
                              color: SearchResultsScreen._textBody,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Guide's Language",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: SearchResultsScreen._textTitle,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _langChip('Vietnamese'),
                      _langChip('English'),
                      _langChip('Korean'),
                      _langChip('Spanish'),
                      _langChip('French'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Fee',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: SearchResultsScreen._textTitle,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.attach_money,
                          size: 16, color: SearchResultsScreen._textBody),
                      const SizedBox(width: 4),
                      const Text(
                        'Fee',
                        style: TextStyle(fontSize: 13, color: SearchResultsScreen._textBody),
                      ),
                      const Spacer(),
                      const Text(
                        '(\$/hour)',
                        style: TextStyle(fontSize: 13, color: SearchResultsScreen._textBody),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: 1,
                    color: const Color(0xFFE0E0E0),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: SearchResultsScreen._teal,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'APPLY FILTERS',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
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
  }

  Widget _langChip(String text) {
    final selected = _languages.contains(text);
    return GestureDetector(
      onTap: () => _toggleLanguage(text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? SearchResultsScreen._teal : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            color: selected ? Colors.white : SearchResultsScreen._textTitle,
          ),
        ),
      ),
    );
  }
}


class _GuideResultCard extends StatelessWidget {
  final String name;
  final String city;
  final String image;

  const _GuideResultCard({
    required this.name,
    required this.city,
    required this.image,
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
              height: 110,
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
                  children: const [
                    Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                    Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                    Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                    Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                    Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: SearchResultsScreen._textTitle,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.place, size: 12, color: SearchResultsScreen._teal),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        city,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          color: SearchResultsScreen._teal,
                        ),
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

class _TourResultCard extends StatelessWidget {
  final String image;
  final String title;
  final String date;
  final String days;
  final String price;

  const _TourResultCard({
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
            child: SizedBox(
              height: 120,
              width: double.infinity,
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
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
                    color: SearchResultsScreen._textTitle,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 12, color: SearchResultsScreen._textBody),
                    const SizedBox(width: 4),
                    Text(
                      date,
                      style: const TextStyle(fontSize: 12, color: SearchResultsScreen._textBody),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 12, color: SearchResultsScreen._textBody),
                    const SizedBox(width: 4),
                    Text(
                      days,
                      style: const TextStyle(fontSize: 12, color: SearchResultsScreen._textBody),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.favorite_border, size: 16, color: SearchResultsScreen._teal),
                        SizedBox(width: 4),
                        Text(
                          '1247 likes',
                          style: TextStyle(fontSize: 11, color: SearchResultsScreen._textBody),
                        ),
                      ],
                    ),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: SearchResultsScreen._teal,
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

