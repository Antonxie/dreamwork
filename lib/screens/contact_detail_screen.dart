import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/contact.dart';

class ContactDetailScreen extends StatelessWidget {
  final Contact contact;

  const ContactDetailScreen({
    super.key,
    required this.contact,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('详细资料'),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz),
            onPressed: () {
              // TODO: 实现更多功能
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildActionButtons(context),
            const SizedBox(height: 20),
            _buildInfoSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: CachedNetworkImageProvider(contact.avatar),
          ),
          const SizedBox(height: 16),
          Text(
            contact.displayName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (contact.nickname != null) ...[
            const SizedBox(height: 8),
            Text(
              '微信号: ${contact.nickname}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
          ],
          if (contact.signature != null) ...[
            const SizedBox(height: 8),
            Text(
              contact.signature!,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {
                // TODO: 实现发消息功能
                Navigator.pop(context);
              },
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('发消息'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF07C160),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                // TODO: 实现音视频通话功能
              },
              icon: const Icon(Icons.videocam_outlined),
              label: const Text('音视频通话'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF07C160),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: const BorderSide(
                  color: Color(0xFF07C160),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          if (contact.phone != null)
            _buildInfoItem(
              icon: Icons.phone,
              title: '电话',
              content: contact.phone!,
              onTap: () {
                // TODO: 实现拨打电话功能
              },
            ),
          if (contact.email != null)
            _buildInfoItem(
              icon: Icons.email,
              title: '邮箱',
              content: contact.email!,
              onTap: () {
                // TODO: 实现发送邮件功能
              },
            ),
          if (contact.region != null)
            _buildInfoItem(
              icon: Icons.location_on,
              title: '地区',
              content: contact.region!,
            ),
          _buildInfoItem(
            icon: Icons.label,
            title: '标签',
            content: '暂无标签',
            onTap: () {
              // TODO: 实现设置标签功能
            },
          ),
          _buildInfoItem(
            icon: Icons.edit,
            title: '备注和标签',
            content: contact.remark ?? '暂无备注',
            onTap: () {
              // TODO: 实现设置备注功能
            },
          ),
          _buildInfoItem(
            icon: contact.isStarred ? Icons.star : Icons.star_border,
            title: contact.isStarred ? '取消星标朋友' : '设为星标朋友',
            content: '',
            onTap: () {
              // TODO: 实现星标功能
            },
          ),
          _buildInfoItem(
            icon: Icons.photo_library,
            title: '朋友圈',
            content: '',
            onTap: () {
              // TODO: 实现查看朋友圈功能
            },
          ),
          _buildInfoItem(
            icon: Icons.more_horiz,
            title: '更多信息',
            content: '',
            onTap: () {
              // TODO: 实现更多信息功能
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String content,
    VoidCallback? onTap,
  }) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE5E5E5),
            width: 0.5,
          ),
        ),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFF07C160),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: content.isNotEmpty
            ? Text(
                content,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              )
            : null,
        trailing: onTap != null
            ? const Icon(
                Icons.chevron_right,
                color: Colors.grey,
              )
            : null,
        onTap: onTap,
      ),
    );
  }
}