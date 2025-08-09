import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // TODO: 实现设置功能
            },
          ),
        ],
      ),
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          final user = userProvider.currentUser;
          
          if (user == null) {
            return const Center(
              child: Text('用户信息加载中...'),
            );
          }

          return ListView(
            children: [
              _buildUserHeader(user),
              const SizedBox(height: 20),
              _buildSection([
                _buildProfileItem(
                  icon: Icons.payment,
                  iconColor: const Color(0xFF07C160),
                  title: '支付',
                  onTap: () {
                    // TODO: 实现支付功能
                  },
                ),
              ]),
              _buildSection([
                _buildProfileItem(
                  icon: Icons.favorite,
                  iconColor: Colors.red,
                  title: '收藏',
                  onTap: () {
                    // TODO: 实现收藏功能
                  },
                ),
                _buildProfileItem(
                  icon: Icons.photo_library,
                  iconColor: Colors.blue,
                  title: '朋友圈',
                  onTap: () {
                    // TODO: 实现朋友圈功能
                  },
                ),
                _buildProfileItem(
                  icon: Icons.credit_card,
                  iconColor: Colors.orange,
                  title: '卡包',
                  onTap: () {
                    // TODO: 实现卡包功能
                  },
                ),
                _buildProfileItem(
                  icon: Icons.emoji_emotions,
                  iconColor: Colors.yellow,
                  title: '表情',
                  onTap: () {
                    // TODO: 实现表情功能
                  },
                ),
              ]),
              _buildSection([
                _buildProfileItem(
                  icon: Icons.settings,
                  iconColor: Colors.grey,
                  title: '设置',
                  onTap: () {
                    // TODO: 实现设置功能
                  },
                ),
              ]),
            ],
          );
        },
      ),
    );
  }

  Widget _buildUserHeader(dynamic user) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: CachedNetworkImageProvider(user.avatar),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                if (user.wechatId != null)
                  Text(
                    '微信号: ${user.wechatId}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                if (user.signature != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    user.signature!,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.qr_code,
              size: 30,
              color: Colors.grey,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _buildSection(List<Widget> items) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E5E5), width: 0.5),
          bottom: BorderSide(color: Color(0xFFE5E5E5), width: 0.5),
        ),
      ),
      child: Column(
        children: items,
      ),
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    Widget? trailing,
    required VoidCallback onTap,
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
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              )
            : null,
        trailing: trailing ??
            const Icon(
              Icons.chevron_right,
              color: Colors.grey,
            ),
        onTap: onTap,
      ),
    );
  }
}