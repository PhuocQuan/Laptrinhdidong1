import 'package:flutter/material.dart';
import 'add_friends_screen.dart';

class ChatDetailScreen extends StatefulWidget {
  const ChatDetailScreen({super.key});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  static const Color _teal = Color(0xFF15CDB2);
  static const Color _bubbleLight = Color(0xFFF3F0F7);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textMuted = Color(0xFF9E9E9E);
  static const Color _surface = Color(0xFFF5F5F5);

  final TextEditingController _messageController = TextEditingController();
  final List<String> _sentMessages = [];
  final List<_AddedFriend> _friends = [];

  bool _voiceMode = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _sentMessages.add(text);
      _messageController.clear();
      _voiceMode = false;
    });
  }

  Future<void> _openAddFriends() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AddFriendsScreen(
          initiallySelectedIds: _friends.map((friend) => friend.id).toList(),
        ),
      ),
    );

    if (!mounted || result is! List) return;

    final mapped = result.whereType<Map>().map((item) {
      final id = item['id'] as String?;
      final name = item['name'] as String?;
      final imagePath = item['imagePath'] as String?;
      if (id == null || name == null || imagePath == null) return null;
      return _AddedFriend(
        id: id,
        name: name,
        imagePath: imagePath,
        welcomeMessage: _defaultWelcomeMessage(id),
      );
    }).whereType<_AddedFriend>().toList();

    setState(() {
      _friends
        ..clear()
        ..addAll(mapped);
    });
  }

  String _defaultWelcomeMessage(String id) {
    switch (id) {
      case 'gil':
        return 'It is a long established fact';
      case 'kerri':
        return 'There are many variations of passages';
      case 'pena':
        return 'Hi, nice to join this chat';
      case 'fitz':
        return 'Let\'s plan the trip together';
      case 'white':
        return 'I can help with the schedule';
      default:
        return 'Hello there';
    }
  }

  void _toggleVoiceMode() {
    setState(() {
      _voiceMode = !_voiceMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final headerAvatars = <String>['lib/media/Emmy.png', ..._friends.map((friend) => friend.imagePath)];

    return Scaffold(
      backgroundColor: _surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _Header(
              onBack: () => Navigator.of(context).pop(),
              avatarPaths: headerAvatars,
              onAddTap: _openAddFriends,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 10, 22, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAEAEA),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text(
                          'Jan 28, 2020',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF666666),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipOval(
                          child: Image.asset(
                            'lib/media/Emmy.png',
                            width: 38,
                            height: 38,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: const [
                                  Text(
                                    'Emmy',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: _textTitle,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    '10:30 AM',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: _textMuted,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              const _IncomingBubble(
                                text: 'hi, this is Emmy',
                                highlighted: true,
                                maxWidth: 138,
                              ),
                              const SizedBox(height: 8),
                              const _IncomingBubble(
                                text:
                                    'It is a long established fact that a reader\nwill be distracted by the',
                                highlighted: true,
                                maxWidth: 292,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '10:31 AM',
                        style: TextStyle(
                          fontSize: 12,
                          color: _textMuted,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: _OutgoingBubble(
                        text: 'as opposed to using \'Content here',
                        maxWidth: 258,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: _OutgoingBubble(
                        text: 'There are many variations of passages',
                        maxWidth: 296,
                      ),
                    ),
                    if (_friends.isNotEmpty) const SizedBox(height: 18),
                    for (final friend in _friends) ...[
                      _AddedFriendMessage(friend: friend),
                      const SizedBox(height: 12),
                    ],
                    if (_sentMessages.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      for (final message in _sentMessages) ...[
                        Align(
                          alignment: Alignment.centerRight,
                          child: _OutgoingBubble(
                            text: message,
                            maxWidth: 296,
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ],
                ),
              ),
            ),
            _voiceMode
                ? _VoiceComposer(
                    onClose: _toggleVoiceMode,
                    onSend: _sendMessage,
                    controller: _messageController,
                  )
                : _Composer(
                    controller: _messageController,
                    onSend: _sendMessage,
                    onMicTap: _toggleVoiceMode,
                  ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onAddTap;
  final List<String> avatarPaths;

  const _Header({
    required this.onBack,
    required this.onAddTap,
    required this.avatarPaths,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: onBack,
            behavior: HitTestBehavior.opaque,
            child: const Icon(
              Icons.arrow_back_ios_new,
              size: 28,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: avatarPaths.length == 1 ? 36 : 74,
            height: 36,
            child: Stack(
              children: [
                for (var i = 0; i < avatarPaths.length && i < 3; i++)
                  Positioned(
                    left: i * 18,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          avatarPaths[i],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: onAddTap,
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Color(0xFFECECEC),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add,
                color: _ChatDetailScreenState._teal,
                size: 24,
              ),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _IncomingBubble extends StatelessWidget {
  final String text;
  final bool highlighted;
  final double maxWidth;

  const _IncomingBubble({
    required this.text,
    required this.highlighted,
    required this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: highlighted ? _ChatDetailScreenState._teal : _ChatDetailScreenState._bubbleLight,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            height: 1.4,
            color: highlighted ? Colors.white : _ChatDetailScreenState._textTitle,
          ),
        ),
      ),
    );
  }
}

class _OutgoingBubble extends StatelessWidget {
  final String text;
  final double maxWidth;

  const _OutgoingBubble({
    required this.text,
    required this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: _ChatDetailScreenState._bubbleLight,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            height: 1.4,
            color: _ChatDetailScreenState._textTitle,
          ),
        ),
      ),
    );
  }
}

class _AddedFriendMessage extends StatelessWidget {
  final _AddedFriend friend;

  const _AddedFriendMessage({required this.friend});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipOval(
          child: Image.asset(
            friend.imagePath,
            width: 38,
            height: 38,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    friend.name,
                    style: const TextStyle(
                      fontSize: 16,
                      color: _ChatDetailScreenState._textTitle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    '10:30 AM',
                    style: TextStyle(
                      fontSize: 12,
                      color: _ChatDetailScreenState._textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _IncomingBubble(
                text: friend.welcomeMessage,
                highlighted: true,
                maxWidth: 220,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Composer extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onMicTap;

  const _Composer({
    required this.controller,
    required this.onSend,
    required this.onMicTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _ChatDetailScreenState._surface,
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
      child: Row(
        children: [
          _CircleAction(icon: Icons.mic_none_rounded, onTap: onMicTap),
          const SizedBox(width: 10),
          const _CircleAction(icon: Icons.image_outlined),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: _ChatDetailScreenState._bubbleLight,
                borderRadius: BorderRadius.circular(21),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: controller,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Type message',
                  hintStyle: TextStyle(
                    color: Color(0xFFA7A7A7),
                    fontSize: 13,
                  ),
                ),
                style: const TextStyle(
                  fontSize: 13,
                  color: _ChatDetailScreenState._textTitle,
                ),
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSend(),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onSend,
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: _ChatDetailScreenState._teal,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VoiceComposer extends StatelessWidget {
  final VoidCallback onClose;
  final VoidCallback onSend;
  final TextEditingController controller;

  const _VoiceComposer({
    required this.onClose,
    required this.onSend,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _ChatDetailScreenState._surface,
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '0:12',
            style: TextStyle(
              fontSize: 13,
              color: _ChatDetailScreenState._textMuted,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              GestureDetector(
                onTap: onClose,
                child: const SizedBox(
                  width: 42,
                  height: 42,
                  child: Icon(Icons.close, size: 32, color: Colors.black87),
                ),
              ),
              const Spacer(),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: const [
                    Icon(Icons.mic_none_rounded, color: _ChatDetailScreenState._teal, size: 30),
                    Positioned(
                      right: 6,
                      child: Icon(Icons.multitrack_audio, color: _ChatDetailScreenState._teal, size: 16),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  controller.text = 'Voice message';
                  onSend();
                },
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: _ChatDetailScreenState._teal,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _CircleAction({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 20,
          color: Colors.black87,
        ),
      ),
    );
  }
}

class _AddedFriend {
  final String id;
  final String name;
  final String imagePath;
  final String welcomeMessage;

  const _AddedFriend({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.welcomeMessage,
  });
}





