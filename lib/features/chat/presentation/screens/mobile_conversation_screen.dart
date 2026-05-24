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
          IconButton(icon: const Icon(Icons.call, color: Colors.blue), onPressed: () {}),
          IconButton(icon: const Icon(Icons.videocam, color: Colors.blue), onPressed: () {}),
          IconButton(icon: const Icon(Icons.info, color: Colors.blue), onPressed: () {}),
        ],
      ),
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
}
