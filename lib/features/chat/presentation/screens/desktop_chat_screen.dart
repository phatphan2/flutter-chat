import 'package:flutter/material.dart';
import '../../domain/entities/dummy_data.dart';
import '../widgets/chat_list_item.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chat_input_bar.dart';

class DesktopChatScreen extends StatefulWidget {
  const DesktopChatScreen({super.key});

  @override
  State<DesktopChatScreen> createState() => _DesktopChatScreenState();
}

class _DesktopChatScreenState extends State<DesktopChatScreen> {
  DummyConversation? _selectedConversation;
  final List<DummyMessage> _messages = List.from(dummyMessages);

  @override
  void initState() {
    super.initState();
    if (dummyConversations.isNotEmpty) {
      _selectedConversation = dummyConversations.first;
    }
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

  Widget _buildSidebar() {
    final theme = Theme.of(context);
    return Container(
      width: 320,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(right: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1))),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Đoạn chat', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.more_horiz),
                      onPressed: () {},
                      style: IconButton.styleFrom(backgroundColor: theme.colorScheme.surfaceContainerHighest),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.edit_square),
                      onPressed: () {},
                      style: IconButton.styleFrom(backgroundColor: theme.colorScheme.surfaceContainerHighest),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Tìm kiếm trên Messenger',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildFilterChip('Tất cả', true),
                _buildFilterChip('Chưa đọc', false),
                _buildFilterChip('Nhóm', false),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: dummyConversations.length,
              itemBuilder: (context, index) {
                final conv = dummyConversations[index];
                return ChatListItem(
                  conversation: conv,
                  isSelected: _selectedConversation?.id == conv.id,
                  onTap: () {
                    setState(() {
                      _selectedConversation = conv;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? theme.colorScheme.primaryContainer.withValues(alpha: 0.2) : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? theme.colorScheme.primary : theme.textTheme.bodyMedium?.color,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildChatArea() {
    final theme = Theme.of(context);
    
    if (_selectedConversation == null) {
      return const Center(child: Text('Chọn một cuộc trò chuyện'));
    }

    return Expanded(
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1))),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(_selectedConversation!.avatarUrl),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedConversation!.name,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        _selectedConversation!.isGroup 
                            ? '${_selectedConversation!.memberCount} thành viên' 
                            : 'Đang hoạt động',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.call, color: Colors.blue), onPressed: () {}),
                IconButton(icon: const Icon(Icons.videocam, color: Colors.blue), onPressed: () {}),
                IconButton(icon: const Icon(Icons.info, color: Colors.blue), onPressed: () {}),
              ],
            ),
          ),
          
          // Messages
          Expanded(
            child: ListView.builder(
              reverse: false, // In a real app with pagination, might use reverse: true
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(message: _messages[index]);
              },
            ),
          ),
          
          // Input
          ChatInputBar(onSend: _handleSendMessage),
        ],
      ),
    );
  }

  Widget _buildInfoPanel() {
    final theme = Theme.of(context);
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(left: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1))),
      ),
      child: Column(
        children: [
          const SizedBox(height: 32),
          CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(_selectedConversation!.avatarUrl),
          ),
          const SizedBox(height: 16),
          Text(
            _selectedConversation!.name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildInfoAction(Icons.person, 'Trang cá nhân'),
              const SizedBox(width: 24),
              _buildInfoAction(Icons.notifications, 'Tắt thông báo'),
              const SizedBox(width: 24),
              _buildInfoAction(Icons.search, 'Tìm kiếm'),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(),
          _buildInfoAccordion('Thông tin về đoạn chat'),
          _buildInfoAccordion('Tùy chỉnh đoạn chat'),
          _buildInfoAccordion('File phương tiện, file và liên kết'),
          _buildInfoAccordion('Quyền riêng tư & hỗ trợ'),
        ],
      ),
    );
  }

  Widget _buildInfoAction(IconData icon, String label) {
    final theme = Theme.of(context);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          _buildSidebar(),
          _buildChatArea(),
          if (_selectedConversation != null) _buildInfoPanel(),
        ],
      ),
    );
  }
}
