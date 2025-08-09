import 'package:flutter/material.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('发现'),
      ),
      body: ListView(
        children: [
          _buildSection([
            _buildDiscoverItem(
              icon: Icons.camera_alt,
              iconColor: Colors.blue,
              title: '朋友圈',
              onTap: () {
                // TODO: 实现朋友圈功能
              },
            ),
          ]),
          _buildSection([
            _buildDiscoverItem(
              icon: Icons.qr_code_scanner,
              iconColor: Colors.green,
              title: '扫一扫',
              onTap: () {
                // TODO: 实现扫一扫功能
              },
            ),
            _buildDiscoverItem(
              icon: Icons.vibration,
              iconColor: Colors.orange,
              title: '摇一摇',
              onTap: () {
                // TODO: 实现摇一摇功能
              },
            ),
          ]),
          _buildSection([
            _buildDiscoverItem(
              icon: Icons.location_on,
              iconColor: Colors.red,
              title: '看一看',
              onTap: () {
                // TODO: 实现看一看功能
              },
            ),
            _buildDiscoverItem(
              icon: Icons.search,
              iconColor: Colors.purple,
              title: '搜一搜',
              onTap: () {
                // TODO: 实现搜一搜功能
              },
            ),
          ]),
          _buildSection([
            _buildDiscoverItem(
              icon: Icons.people,
              iconColor: Colors.teal,
              title: '附近的人',
              onTap: () {
                // TODO: 实现附近的人功能
              },
            ),
          ]),
          _buildSection([
            _buildDiscoverItem(
              icon: Icons.shopping_bag,
              iconColor: Colors.indigo,
              title: '购物',
              onTap: () {
                // TODO: 实现购物功能
              },
            ),
            _buildDiscoverItem(
              icon: Icons.games,
              iconColor: Colors.pink,
              title: '游戏',
              onTap: () {
                // TODO: 实现游戏功能
              },
            ),
          ]),
          _buildSection([
            _buildDiscoverItem(
              icon: Icons.article,
              iconColor: Colors.brown,
              title: '小程序',
              onTap: () {
                // TODO: 实现小程序功能
              },
            ),
          ]),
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

  Widget _buildDiscoverItem({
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