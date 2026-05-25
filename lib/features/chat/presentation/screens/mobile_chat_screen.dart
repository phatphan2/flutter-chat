import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/dummy_data.dart';
import '../widgets/chat_list_item.dart';
import '../widgets/online_user_avatar.dart';

class MobileChatScreen extends StatefulWidget {
  const MobileChatScreen({super.key});

  @override
  State<MobileChatScreen> createState() => _MobileChatScreenState();
}

class _MobileChatScreenState extends State<MobileChatScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Nội Bộ', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [

          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
            style: IconButton.styleFrom(backgroundColor: theme.colorScheme.surfaceContainerHighest),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Tìm kiếm...',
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
          ),
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildFilterChip(theme, 'Tất cả', true),
                  _buildFilterChip(theme, 'Chưa đọc', false),
                  _buildFilterChip(theme, 'Nhóm', false),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: dummyUsers.length,
                itemBuilder: (context, index) {
                  final user = dummyUsers[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: OnlineUserAvatar(
                      avatarUrl: user.avatarUrl,
                      name: user.name,
                      isOnline: user.isOnline,
                    ),
                  );
                },
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final conv = dummyConversations[index];
                return ChatListItem(
                  conversation: conv,
                  onTap: () {
                    // Navigate to individual chat screen
                    context.push('/chat/${conv.id}');
                  },
                );
              },
              childCount: dummyConversations.length,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildFilterChip(ThemeData theme, String label, bool isSelected) {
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
}
