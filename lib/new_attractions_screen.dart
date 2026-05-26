import 'package:flutter/material.dart';

const Color _teal = Color(0xFF2ED9B9);
const Color _textTitle = Color(0xFF212121);
const Color _textBody = Color(0xFF616161);

class NewAttractionsScreen extends StatefulWidget {
  const NewAttractionsScreen({super.key});

  @override
  State<NewAttractionsScreen> createState() => _NewAttractionsScreenState();
}

class _NewAttractionsScreenState extends State<NewAttractionsScreen> {
  final TextEditingController _controller = TextEditingController();

  final List<String> _allSuggestions = const [
    'Cong Coffee',
    'Cong Hoa Market',
    'Cong Cho',
    'Cong Church',
  ];

  String _query = '';
  bool _added = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<String> get _filteredSuggestions {
    if (_query.isEmpty) return _allSuggestions;
    final lower = _query.toLowerCase();
    return _allSuggestions
        .where((s) => s.toLowerCase().contains(lower))
        .toList();
  }

  void _onDone() {
    if (_added) {
      Navigator.of(context).pop({
        'title': 'Cong Coffee',
        'imagePath': 'lib/media/Mask Group (17).png',
      });
    } else {
      Navigator.of(context).pop();
    }
  }

  void _addPlace() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _added = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.close, size: 20, color: Colors.black87),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'New Attractions',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: _textTitle,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _onDone,
                    child: const Text(
                      'DONE',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _teal,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (!_added) ...[
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Type a Place',
                                  hintStyle: TextStyle(
                                    fontSize: 14,
                                    color: _textBody,
                                  ),
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    _query = value;
                                  });
                                },
                              ),
                            ),
                            GestureDetector(
                              onTap: _addPlace,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _teal,
                                ),
                                child: const Icon(
                                  Icons.add,
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1, color: Color(0xFFE0E0E0)),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _filteredSuggestions.length,
                        itemBuilder: (context, index) {
                          final suggestion = _filteredSuggestions[index];
                          final isFirst = index == 0;
                          return Container(
                            color: isFirst ? const Color(0xFFF5F5F5) : Colors.white,
                            child: ListTile(
                              title: Text(
                                suggestion,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: _textTitle,
                                ),
                              ),
                              onTap: () {
                                setState(() {
                                  _controller.text = suggestion;
                                  _query = suggestion;
                                  if (suggestion == 'Cong Coffee') {
                                    _added = true;
                                  }
                                });
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Type a Place',
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: _textBody,
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {
                              _query = value;
                            });
                          },
                        ),
                      ),
                      GestureDetector(
                        onTap: _addPlace,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFF5F5F5),
                          ),
                          child: const Icon(
                            Icons.add,
                            size: 18,
                            color: _textBody,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Align(
                  alignment: Alignment.centerLeft,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      width: 180,
                      height: 100,
                      child: Stack(
                        children: [
                          Image.asset(
                            'lib/media/Mask Group (17).png',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                          Positioned(
                            left: 10,
                            bottom: 10,
                            child: const Text(
                              'Cong Coffee',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    offset: Offset(0, 1),
                                    blurRadius: 2,
                                    color: Colors.black54,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            right: 10,
                            top: 10,
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: _teal,
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

