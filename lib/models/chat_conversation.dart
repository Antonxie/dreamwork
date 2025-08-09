import 'chat_message.dart';

class ChatConversation {
  final String id;
  final String name;
  final String avatar;
  final ChatMessage? lastMessage;
  final int unreadCount;
  final DateTime lastActiveTime;
  final bool isGroup;
  final bool isMuted;
  final bool isPinned;

  ChatConversation({
    required this.id,
    required this.name,
    required this.avatar,
    this.lastMessage,
    this.unreadCount = 0,
    required this.lastActiveTime,
    this.isGroup = false,
    this.isMuted = false,
    this.isPinned = false,
  });

  ChatConversation copyWith({
    String? id,
    String? name,
    String? avatar,
    ChatMessage? lastMessage,
    int? unreadCount,
    DateTime? lastActiveTime,
    bool? isGroup,
    bool? isMuted,
    bool? isPinned,
  }) {
    return ChatConversation(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      lastMessage: lastMessage ?? this.lastMessage,
      unreadCount: unreadCount ?? this.unreadCount,
      lastActiveTime: lastActiveTime ?? this.lastActiveTime,
      isGroup: isGroup ?? this.isGroup,
      isMuted: isMuted ?? this.isMuted,
      isPinned: isPinned ?? this.isPinned,
    );
  }
}