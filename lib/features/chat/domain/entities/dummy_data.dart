class DummyUser {
  final String id;
  final String name;
  final String avatarUrl;
  final bool isOnline;

  const DummyUser({
    required this.id,
    required this.name,
    required this.avatarUrl,
    this.isOnline = false,
  });
}

class DummyConversation {
  final String id;
  final String name;
  final String avatarUrl;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;
  final bool isGroup;
  final int memberCount;

  const DummyConversation({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.isGroup = false,
    this.memberCount = 2,
  });
}

class DummyMessage {
  final String id;
  final String senderId;
  final String senderName;
  final String senderAvatar;
  final String content;
  final DateTime timestamp;
  final bool isMe;

  const DummyMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.senderAvatar,
    required this.content,
    required this.timestamp,
    required this.isMe,
  });
}

final dummyUsers = [
  const DummyUser(id: '1', name: 'Anh Tuấn', avatarUrl: 'https://i.pravatar.cc/150?img=11', isOnline: true),
  const DummyUser(id: '2', name: 'Minh', avatarUrl: 'https://i.pravatar.cc/150?img=12', isOnline: true),
  const DummyUser(id: '3', name: 'Hương', avatarUrl: 'https://i.pravatar.cc/150?img=5', isOnline: true),
  const DummyUser(id: '4', name: 'Duy Phong', avatarUrl: 'https://i.pravatar.cc/150?img=15', isOnline: false),
  const DummyUser(id: '5', name: 'Ngọc Tiên', avatarUrl: 'https://i.pravatar.cc/150?img=9', isOnline: true),
];

final dummyConversations = [
  DummyConversation(
    id: 'c1',
    name: 'Phòng Kỹ Thuật',
    avatarUrl: 'https://i.pravatar.cc/150?img=33',
    lastMessage: 'Bạn: Đã deploy server xong nhé.',
    lastMessageTime: DateTime.now().subtract(const Duration(minutes: 5)),
    unreadCount: 0,
    isGroup: true,
    memberCount: 5,
  ),
  DummyConversation(
    id: 'c2',
    name: 'Duyên, Lý',
    avatarUrl: 'https://i.pravatar.cc/150?img=5',
    lastMessage: 'Cuộc gọi video đã kết thúc.',
    lastMessageTime: DateTime.now().subtract(const Duration(minutes: 45)),
    unreadCount: 2,
    isGroup: true,
    memberCount: 3,
  ),
  DummyConversation(
    id: 'c3',
    name: 'Tuấn Khương',
    avatarUrl: 'https://i.pravatar.cc/150?img=11',
    lastMessage: 'Bạn: Đi test ik',
    lastMessageTime: DateTime.now().subtract(const Duration(hours: 3)),
    unreadCount: 0,
  ),
  DummyConversation(
    id: 'c4',
    name: 'Đội Bóng Đá Công Ty',
    avatarUrl: 'https://i.pravatar.cc/150?img=12',
    lastMessage: 'Sếp gửi một nhãn dán.',
    lastMessageTime: DateTime.now().subtract(const Duration(hours: 5)),
    unreadCount: 5,
    isGroup: true,
    memberCount: 12,
  ),
  DummyConversation(
    id: 'c5',
    name: 'Phat Phan',
    avatarUrl: 'https://i.pravatar.cc/150?img=68',
    lastMessage: 'Để tí mò coi có product nào không k',
    lastMessageTime: DateTime.now().subtract(const Duration(hours: 7)),
    unreadCount: 0,
  ),
];

final dummyMessages = [
  DummyMessage(
    id: 'm1',
    senderId: '2',
    senderName: 'Minh',
    senderAvatar: 'https://i.pravatar.cc/150?img=12',
    content: 'Chào buổi sáng cả phòng. Lịch họp lúc 10h nhé.',
    timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    isMe: false,
  ),
  DummyMessage(
    id: 'm2',
    senderId: '3',
    senderName: 'Hương',
    senderAvatar: 'https://i.pravatar.cc/150?img=5',
    content: 'Ok anh, em đang chuẩn bị slide rồi.',
    timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 55)),
    isMe: false,
  ),
  DummyMessage(
    id: 'm3',
    senderId: 'me',
    senderName: 'Tôi',
    senderAvatar: '',
    content: 'Em sẽ trình bày phần backend nhé.',
    timestamp: DateTime.now().subtract(const Duration(hours: 1, minutes: 50)),
    isMe: true,
  ),
  DummyMessage(
    id: 'm4',
    senderId: '1',
    senderName: 'Anh Tuấn',
    senderAvatar: 'https://i.pravatar.cc/150?img=11',
    content: 'Nhớ check lại log của server hqa bị down nha mấy đứa.',
    timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
    isMe: false,
  ),
  DummyMessage(
    id: 'm5',
    senderId: 'me',
    senderName: 'Tôi',
    senderAvatar: '',
    content: 'Bạn: Đã deploy server xong nhé.',
    timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
    isMe: true,
  ),
];
