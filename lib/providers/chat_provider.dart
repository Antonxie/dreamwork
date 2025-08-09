import 'package:flutter/material.dart';
import '../models/chat_conversation.dart';
import '../models/chat_message.dart';

class ChatProvider extends ChangeNotifier {
  List<ChatConversation> _conversations = [];
  Map<String, List<ChatMessage>> _messages = {};

  List<ChatConversation> get conversations => _conversations;
  
  List<ChatMessage> getMessages(String conversationId) {
    return _messages[conversationId] ?? [];
  }

  ChatProvider() {
    _initializeMockData();
  }

  void _initializeMockData() {
    // 模拟聊天会话数据
    _conversations = [
      ChatConversation(
        id: '1',
        name: '张三',
        avatar: 'assets/images/avatar_placeholder.svg',
        lastMessage: ChatMessage(
          id: '1',
          senderId: '2',
          senderName: '张三',
          senderAvatar: 'assets/images/avatar_placeholder.svg',
          content: '你好，最近怎么样？',
          type: MessageType.text,
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
          isMe: false,
        ),
        unreadCount: 2,
        lastActiveTime: DateTime.now().subtract(const Duration(minutes: 5)),
        isPinned: true,
      ),
      ChatConversation(
        id: '2',
        name: '工作群',
        avatar: 'assets/images/avatar_placeholder.svg',
        lastMessage: ChatMessage(
          id: '2',
          senderId: '3',
          senderName: '李四',
          senderAvatar: 'assets/images/avatar_placeholder.svg',
          content: '明天的会议改到下午3点',
          type: MessageType.text,
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          isMe: false,
        ),
        unreadCount: 0,
        lastActiveTime: DateTime.now().subtract(const Duration(hours: 1)),
        isGroup: true,
      ),
      ChatConversation(
        id: '3',
        name: '李四',
        avatar: 'assets/images/avatar_placeholder.svg',
        lastMessage: ChatMessage(
          id: '3',
          senderId: '1',
          senderName: '我',
          senderAvatar: 'assets/images/avatar_placeholder.svg',
          content: '周末一起吃饭吧',
          type: MessageType.text,
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          isMe: true,
        ),
        unreadCount: 1,
        lastActiveTime: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      ChatConversation(
        id: '4',
        name: '家庭群',
        avatar: 'assets/images/avatar_placeholder.svg',
        lastMessage: ChatMessage(
          id: '4',
          senderId: '1',
          senderName: '我',
          senderAvatar: 'assets/images/avatar_placeholder.svg',
          content: '记得回家吃饭',
          type: MessageType.text,
          timestamp: DateTime.now().subtract(const Duration(hours: 3)),
          isMe: true,
        ),
        unreadCount: 0,
        lastActiveTime: DateTime.now().subtract(const Duration(hours: 3)),
      ),
    ];

    // 模拟聊天消息数据
    _messages['1'] = [
      ChatMessage(
        id: '1',
        senderId: '2',
        senderName: '张三',
        senderAvatar: 'assets/images/avatar_placeholder.svg',
        content: '你好！',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isMe: false,
      ),
      ChatMessage(
        id: '2',
        senderId: '1',
        senderName: '我',
        senderAvatar: 'assets/images/avatar_placeholder.svg',
        content: '你好，最近怎么样？',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        isMe: true,
      ),
      ChatMessage(
        id: '3',
        senderId: '2',
        senderName: '张三',
        senderAvatar: 'assets/images/avatar_placeholder.svg',
        content: '挺好的，你呢？工作忙吗？',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        isMe: false,
      ),
    ];
  }

  void sendMessage(String conversationId, String content, MessageType type) {
    final message = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: '1',
      senderName: '我',
      senderAvatar: 'assets/images/avatar_placeholder.svg',
      content: content,
      type: type,
      timestamp: DateTime.now(),
      isMe: true,
    );

    if (_messages[conversationId] == null) {
      _messages[conversationId] = [];
    }
    _messages[conversationId]!.add(message);

    // 更新会话的最后一条消息
    final conversationIndex = _conversations.indexWhere((c) => c.id == conversationId);
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        lastMessage: message,
        lastActiveTime: DateTime.now(),
      );
    }

    notifyListeners();
  }

  void markAsRead(String conversationId) {
    final conversationIndex = _conversations.indexWhere((c) => c.id == conversationId);
    if (conversationIndex != -1) {
      _conversations[conversationIndex] = _conversations[conversationIndex].copyWith(
        unreadCount: 0,
      );
      notifyListeners();
    }
  }
}