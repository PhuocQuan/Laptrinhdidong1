import 'package:flutter/material.dart';

class AddFriendsScreen extends StatefulWidget {
  final List<String> initiallySelectedIds;

  const AddFriendsScreen({
    super.key,
    this.initiallySelectedIds = const [],
  });

  @override
  State<AddFriendsScreen> createState() => _AddFriendsScreenState();
}

class _AddFriendsScreenState extends State<AddFriendsScreen> {
  static const Color _teal = Color(0xFF15CDB2);
  static const Color _textTitle = Color(0xFF212121);

  static const List<_FriendItem> _friends = [
    _FriendItem(id: 'pena', name: 'Pena Valdez', imagePath: 'lib/media/Valdez.png'),
    _FriendItem(id: 'gil', name: 'Gil Hajoon', imagePath: 'lib/media/Gil.png'),
    _FriendItem(id: 'fitz', name: 'Fitzgerald', imagePath: 'lib/media/Fitz.png'),
    _FriendItem(id: 'kerri', name: 'KerriBarber', imagePath: 'lib/media/Kerri.png'),
    _FriendItem(id: 'white', name: 'WhiteCastaneda', imagePath: 'lib/media/White.png'),
  ];

  final TextEditingController _searchController = TextEditingController();
  late final Set<String> _selectedIds = {...widget.initiallySelectedIds};
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_FriendItem> get _filteredFriends {
    if (_query.isEmpty) return _friends;
    final keyword = _query.toLowerCase();
    return _friends.where((friend) => friend.name.toLowerCase().contains(keyword)).toList();
  }

  List<_FriendItem> get _selectedFriends {
    return _friends.where((friend) => _selectedIds.contains(friend.id)).toList();
  }

  void _toggleFriend(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _done() {
    Navigator.of(context).pop(
      _selectedFriends
          .map(
            (friend) => {
              'id': friend.id,
              'name': friend.name,
              'imagePath': friend.imagePath,
            },
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    behavior: HitTestBehavior.opaque,
                    child: const Icon(Icons.arrow_back_ios_new, size: 28, color: Colors.black87),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Add Friends',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: _textTitle,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _done,
                    behavior: HitTestBehavior.opaque,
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
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
              child: Container(
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFECECEC),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    const Icon(Icons.search, size: 20, color: Color(0xFF7C7C7C)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Search Friend',
                          hintStyle: TextStyle(fontSize: 13, color: Color(0xFF6F6F6F)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: SizedBox(
                height: 68,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _selectedFriends
                        .map(
                          (friend) => Padding(
                            padding: const EdgeInsets.only(right: 14),
                            child: _SelectedFriendChip(
                              friend: friend,
                              onRemove: () => _toggleFriend(friend.id),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 6),
              height: 1,
              color: const Color(0xFFE0E0E0),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                itemCount: _filteredFriends.length,
                itemBuilder: (context, index) {
                  final friend = _filteredFriends[index];
                  final selected = _selectedIds.contains(friend.id);
                  return _FriendRow(
                    friend: friend,
                    selected: selected,
                    onTap: () => _toggleFriend(friend.id),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectedFriendChip extends StatelessWidget {
  final _FriendItem friend;
  final VoidCallback onRemove;

  const _SelectedFriendChip({
    required this.friend,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54,
      height: 54,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ClipOval(
              child: Image.asset(friend.imagePath, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            right: -2,
            top: -2,
            child: GestureDetector(
              onTap: onRemove,
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Color(0xFF111111),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, size: 14, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FriendRow extends StatelessWidget {
  final _FriendItem friend;
  final bool selected;
  final VoidCallback onTap;

  const _FriendRow({
    required this.friend,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            ClipOval(
              child: Image.asset(
                friend.imagePath,
                width: 54,
                height: 54,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                friend.name,
                style: const TextStyle(
                  fontSize: 16,
                  color: _AddFriendsScreenState._textTitle,
                ),
              ),
            ),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? _AddFriendsScreenState._teal : Colors.transparent,
                border: Border.all(
                  color: selected ? _AddFriendsScreenState._teal : const Color(0xFF9E9E9E),
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, size: 20, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _FriendItem {
  final String id;
  final String name;
  final String imagePath;

  const _FriendItem({
    required this.id,
    required this.name,
    required this.imagePath,
  });
}
