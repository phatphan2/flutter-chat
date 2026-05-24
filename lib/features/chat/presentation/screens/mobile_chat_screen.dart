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
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Nội Bộ', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_square),
            onPressed: () {},
            style: IconButton.styleFrom(backgroundColor: theme.colorScheme.surfaceContainerHighest),
          ),
          const SizedBox(width: 8),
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
            child: SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: dummyUsers.length + 1, // +1 for "Your Story" or "Create"
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _buildCreateNoteItem(theme);
                  }
                  final user = dummyUsers[index - 1];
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
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Đoạn chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Danh bạ',
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('3'),
              child: Icon(Icons.notifications_none),
            ),
            selectedIcon: Badge(
              label: Text('3'),
              child: Icon(Icons.notifications),
            ),
            label: 'Thông báo',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu),
            selectedIcon: Icon(Icons.menu),
            label: 'Menu',
          ),
        ],
      ),
    );
  }

  Widget _buildCreateNoteItem(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                child: const Icon(Icons.add, size: 28),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const SizedBox(
            width: 56,
            child: Text(
              'Tạo tin',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
