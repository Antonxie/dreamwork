import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/chat_provider.dart';
import '../models/chat_conversation.dart';
import 'chat_detail_screen.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('微信'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: 实现搜索功能
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: 实现添加功能
            },
          ),
        ],
      ),
      body: Consumer<ChatProvider>(
        builder: (context, chatProvider, child) {
          final conversations = chatProvider.conversations;
          
          if (conversations.isEmpty) {
            return const Center(
              child: Text(
                '暂无聊天记录',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            );
          }

          return ListView.builder(
            itemCount: conversations.length,
            itemBuilder: (context, index) {
              final conversation = conversations[index];
              return _buildConversationItem(context, conversation, chatProvider);
            },
          );
        },
      ),
    );
  }

  Widget _buildConversationItem(
    BuildContext context,
    ChatConversation conversation,
    ChatProvider chatProvider,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: conversation.isPinned ? const Color(0xFFF5F5F5) : Colors.white,
        border: const Border(
          bottom: BorderSide(
            color: Color(0xFFE5E5E5),
            width: 0.5,
          ),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Stack(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: CachedNetworkImageProvider(conversation.avatar),
            ),
            if (conversation.unreadCount > 0)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    conversation.unreadCount > 99 
                        ? '99+' 
                        : conversation.unreadCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            if (conversation.isMuted)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.grey,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.volume_off,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
        title: Row(
          children: [
            if (conversation.isPinned)
              const Icon(
                Icons.push_pin,
                size: 16,
                color: Colors.orange,
              ),
            if (conversation.isPinned) const SizedBox(width: 4),
            Expanded(
              child: Text(
                conversation.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        subtitle: conversation.lastMessage != null
            ? Text(
                _getMessagePreview(conversation.lastMessage!),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : null,
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              _formatTime(conversation.lastActiveTime),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
            if (conversation.isGroup)
              const SizedBox(height: 4),
            if (conversation.isGroup)
              Icon(
                Icons.group,
                size: 16,
                color: Colors.grey[500],
              ),
          ],
        ),
        onTap: () {
          chatProvider.markAsRead(conversation.id);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatDetailScreen(conversation: conversation),
            ),
          );
        },
      ),
    );
  }

  String _getMessagePreview(dynamic lastMessage) {
    switch (lastMessage.type.toString()) {
      case 'MessageType.image':
        return '[图片]';
      case 'MessageType.voice':
        return '[语音]';
      case 'MessageType.video':
        return '[视频]';
      case 'MessageType.location':
        return '[位置]';
      case 'MessageType.file':
        return '[文件]';
      default:
        return lastMessage.content;
    }
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays > 0) {
      if (difference.inDays == 1) {
        return '昨天';
      } else if (difference.inDays < 7) {
        return DateFormat('E', 'zh_CN').format(time);
      } else {
        return DateFormat('MM/dd').format(time);
      }
    } else {
      return DateFormat('HH:mm').format(time);
    }
  }
}