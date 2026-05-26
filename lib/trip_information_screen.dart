import 'package:flutter/material.dart';
import 'new_attractions_screen.dart';

const Color _teal = Color(0xFF2ED9B9);
const Color _textTitle = Color(0xFF212121);
const Color _textBody = Color(0xFF616161);

class TripInformationScreen extends StatefulWidget {
  const TripInformationScreen({super.key});

  @override
  State<TripInformationScreen> createState() => _TripInformationScreenState();
}

class _TripInformationScreenState extends State<TripInformationScreen> {
  int _travelerCount = 1;
  DateTime? _selectedDate;
  TimeOfDay? _fromTime;
  TimeOfDay? _toTime;

  final TextEditingController _dateController = TextEditingController();

  bool _dragonSelected = false;
  bool _chamSelected = false;
  bool _myKheSelected = false;

  String? _newAttractionTitle;
  String? _newAttractionImage;
  bool _newAttractionSelected = false;

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text =
            '${picked.month.toString().padLeft(2, '0')}/${picked.day.toString().padLeft(2, '0')}/${picked.year.toString().substring(2)}';
      });
    }
  }

  Future<void> _pickFromTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _fromTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _fromTime = picked;
      });
    }
  }

  Future<void> _pickToTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _toTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _toTime = picked;
      });
    }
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
                        'Trip Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: _textTitle,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 32), // để cân với icon bên trái
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Date',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _textTitle,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _dateController,
                readOnly: true,
                onTap: _pickDate,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.calendar_today_outlined, size: 18, color: _textBody),
                  hintText: 'mm/dd/yy',
                  hintStyle: const TextStyle(fontSize: 14, color: _textBody),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: _teal),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Time',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _textTitle,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: _pickFromTime,
                          child: Row(
                            children: [
                              const Icon(Icons.access_time, size: 18, color: _textBody),
                              const SizedBox(width: 6),
                              Text(
                                _fromTime == null ? 'From' : _fromTime!.format(context),
                                style: const TextStyle(fontSize: 14, color: _textBody),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 1,
                          color: const Color(0xFFE0E0E0),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: _pickToTime,
                          child: Row(
                            children: [
                              const Icon(Icons.access_time, size: 18, color: _textBody),
                              const SizedBox(width: 6),
                              Text(
                                _toTime == null ? 'To' : _toTime!.format(context),
                                style: const TextStyle(fontSize: 14, color: _textBody),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 1,
                          color: const Color(0xFFE0E0E0),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'City',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _textTitle,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: const [
                  Icon(Icons.place, size: 18, color: _textBody),
                  SizedBox(width: 6),
                  Text(
                    'Danang',
                    style: TextStyle(fontSize: 14, color: _textBody),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Number of travelers',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _textTitle,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SquareButton(
                    icon: Icons.arrow_drop_down,
                    onTap: () {
                      setState(() {
                        if (_travelerCount > 1) _travelerCount--;
                      });
                    },
                  ),
                  const SizedBox(width: 24),
                  Column(
                    children: [
                      Text(
                        '$_travelerCount',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: _textTitle,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 80,
                        height: 1,
                        color: const Color(0xFFE0E0E0),
                      ),
                    ],
                  ),
                  const SizedBox(width: 24),
                  _SquareButton(
                    icon: Icons.arrow_drop_up,
                    onTap: () {
                      setState(() {
                        _travelerCount++;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Attractions',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _textTitle,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Builder(
                  builder: (context) {
                    final List<Widget> attractionCards = [];

                    if (_newAttractionTitle != null && _newAttractionImage != null) {
                      attractionCards.add(
                        Expanded(
                          child: _AttractionCard(
                            imagePath: _newAttractionImage!,
                            title: _newAttractionTitle!,
                            selected: _newAttractionSelected,
                            onTap: () {
                              setState(() {
                                _newAttractionSelected = !_newAttractionSelected;
                              });
                            },
                          ),
                        ),
                      );
                    }

                    attractionCards.add(
                      Expanded(
                        child: _AttractionCard(
                          imagePath: 'lib/media/Mask Group (16).png',
                          title: 'Dragon Bridge',
                          selected: _dragonSelected,
                          onTap: () {
                            setState(() {
                              _dragonSelected = !_dragonSelected;
                            });
                          },
                        ),
                      ),
                    );

                    attractionCards.add(
                      Expanded(
                        child: _AttractionCard(
                          imagePath: 'lib/media/Group 47.png',
                          title: 'Cham Museum',
                          selected: _chamSelected,
                          onTap: () {
                            setState(() {
                              _chamSelected = !_chamSelected;
                            });
                          },
                        ),
                      ),
                    );

                    attractionCards.add(
                      Expanded(
                        child: _AttractionCard(
                          imagePath: 'lib/media/Group 46.png',
                          title: 'My Khe Beach',
                          selected: _myKheSelected,
                          onTap: () {
                            setState(() {
                              _myKheSelected = !_myKheSelected;
                            });
                          },
                        ),
                      ),
                    );

                    final List<Widget> rows = [];

                    Widget? firstAttraction;
                    if (attractionCards.isNotEmpty) {
                      firstAttraction = attractionCards.removeAt(0);
                    }

                    rows.add(
                      Row(
                        children: [
                          Expanded(
                            child: _AddNewCard(
                              onTap: () async {
                                final result = await Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const NewAttractionsScreen(),
                                  ),
                                );
                                if (!mounted) return;
                                if (result is Map<String, dynamic>) {
                                  setState(() {
                                    _newAttractionTitle = result['title'] as String?;
                                    _newAttractionImage = result['imagePath'] as String?;
                                    _newAttractionSelected = true;
                                  });
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          if (firstAttraction != null) firstAttraction else const Spacer(),
                        ],
                      ),
                    );

                    while (attractionCards.isNotEmpty) {
                      final left = attractionCards.removeAt(0);
                      Widget? right;
                      if (attractionCards.isNotEmpty) {
                        right = attractionCards.removeAt(0);
                      }
                      rows.add(const SizedBox(height: 12));
                      rows.add(
                        Row(
                          children: [
                            left,
                            const SizedBox(width: 12),
                            right ?? const Spacer(),
                          ],
                        ),
                      );
                    }

                    return Column(
                      children: rows,
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'DONE',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SquareButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SquareButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFE0F7FA),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 22, color: TripInformationScreenStateColors.iconColor),
      ),
    );
  }
}

class TripInformationScreenStateColors {
  static const Color iconColor = Color(0xFF009688);
}

class _AddNewCard extends StatelessWidget {
  final VoidCallback onTap;

  const _AddNewCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 28, color: _teal),
            const SizedBox(height: 4),
            Text(
              'Add New',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: _textBody,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttractionCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _AttractionCard({
    required this.imagePath,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 90,
              width: double.infinity,
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 10,
            bottom: 10,
            child: Text(
              title,
              style: const TextStyle(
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
          if (selected)
            Positioned(
              right: 10,
              top: 10,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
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
    );
  }
}

