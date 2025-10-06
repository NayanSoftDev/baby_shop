class ChatMessage {
  final String id;
  final String message;
  final DateTime timestamp;
  final bool isUser;
  final String? imageUrl;

  ChatMessage({
    required this.id,
    required this.message,
    required this.timestamp,
    required this.isUser,
    this.imageUrl,
  });
}

class ChatContact {
  final String id;
  final String name;
  final String lastMessage;
  final DateTime lastMessageTime;
  final String imageUrl;
  final int unreadCount;

  ChatContact({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.imageUrl,
    this.unreadCount = 0,
  });
}