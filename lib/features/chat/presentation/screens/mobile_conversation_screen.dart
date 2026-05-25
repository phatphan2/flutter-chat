import 'package:flutter/material.dart';
import '../../domain/entities/dummy_data.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input_bar.dart';

class MobileConversationScreen extends StatefulWidget {
  final String conversationId;

  const MobileConversationScreen({super.key, required this.conversationId});

  @override
  State<MobileConversationScreen> createState() => _MobileConversationScreenState();
}

class _MobileConversationScreenState extends State<MobileConversationScreen> {
  late DummyConversation _conversation;
  final List<DummyMessage> _messages = List.from(dummyMessages);

  @override
  void initState() {
    super.initState();
    // Find conversation by id, fallback to first if not found
    _conversation = dummyConversations.firstWhere(
      (c) => c.id == widget.conversationId,
      orElse: () => dummyConversations.first,
    );
  }

  void _handleSendMessage(String text) {
    setState(() {
      _messages.add(
        DummyMessage(
          id: DateTime.now().toString(),
          senderId: 'me',
          senderName: 'Tôi',
          senderAvatar: '',
          content: text,
          timestamp: DateTime.now(),
          isMe: true,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(_conversation.avatarUrl),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _conversation.name,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _conversation.isGroup 
                        ? '${_conversation.memberCount} thành viên' 
                        : 'Đang hoạt động',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Builder(
            builder: (context) {
              return IconButton(
                icon: const Icon(Icons.info, color: Colors.blue), 
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
              );
            }
          ),
        ],
      ),
      endDrawer: _buildEndDrawer(context),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(message: _messages[index]);
              },
            ),
          ),
          ChatInputBar(onSend: _handleSendMessage),
        ],
      ),
    );
  }

  Widget _buildEndDrawer(BuildContext context) {
    final theme = Theme.of(context);
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 32),
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(_conversation.avatarUrl),
            ),
            const SizedBox(height: 16),
            Text(
              _conversation.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildInfoAction(theme, Icons.notifications, 'Tắt thông báo'),
                const SizedBox(width: 24),
                _buildInfoAction(theme, Icons.search, 'Tìm kiếm'),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(),
            _buildInfoAccordion('Thành viên trong đoạn chat'),
            _buildInfoAccordion('File phương tiện, file và liên kết'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoAction(ThemeData theme, IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 70,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
            maxLines: 2,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoAccordion(String title) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.keyboard_arrow_down),
      onTap: () {},
    );
  }
}
