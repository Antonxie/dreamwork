import 'package:flutter/material.dart';
import '../models/contact.dart';

class ContactProvider extends ChangeNotifier {
  List<Contact> _contacts = [];
  List<Contact> _starredContacts = [];

  List<Contact> get contacts => _contacts;
  List<Contact> get starredContacts => _starredContacts;

  ContactProvider() {
    _initializeMockData();
  }

  void _initializeMockData() {
    _contacts = [
      Contact(
        id: '1',
        name: '张三',
        avatar: 'assets/images/avatar_placeholder.svg',
        nickname: 'zhangsan',
        phone: '13800138001',
        region: '北京',
        signature: '生活就像一盒巧克力',
        isStarred: true,
      ),
      Contact(
        id: '2',
        name: '李四',
        avatar: 'assets/images/avatar_placeholder.svg',
        nickname: 'lisi',
        phone: '13800138002',
        region: '上海',
        signature: '今天也要加油哦！',
        isStarred: false,
      ),
      Contact(
        id: '3',
        name: '王五',
        avatar: 'assets/images/avatar_placeholder.svg',
        nickname: 'wangwu',
        phone: '13800138003',
        region: '广州',
        signature: '做最好的自己',
        isStarred: false,
      ),
      Contact(
        id: '4',
        name: '赵六',
        avatar: 'assets/images/avatar_placeholder.svg',
        nickname: 'zhaoliu',
        phone: '13800138004',
        region: '深圳',
        signature: '心若向阳，无谓悲伤',
        isStarred: true,
      ),
      Contact(
        id: '5',
        name: '钱七',
        avatar: 'assets/images/avatar_placeholder.svg',
        nickname: 'qianqi',
        phone: '13800138005',
        region: '杭州',
        signature: '简单生活，快乐工作',
        isStarred: false,
      ),
    ];

    _starredContacts = _contacts.where((contact) => contact.isStarred).toList();
  }

  void toggleStar(String contactId) {
    final index = _contacts.indexWhere((contact) => contact.id == contactId);
    if (index != -1) {
      _contacts[index] = _contacts[index].copyWith(
        isStarred: !_contacts[index].isStarred,
      );
      _updateStarredContacts();
      notifyListeners();
    }
  }

  void _updateStarredContacts() {
    _starredContacts = _contacts.where((contact) => contact.isStarred).toList();
  }

  List<Contact> searchContacts(String query) {
    if (query.isEmpty) return _contacts;
    
    return _contacts.where((contact) {
      return contact.name.toLowerCase().contains(query.toLowerCase()) ||
             (contact.nickname?.toLowerCase().contains(query.toLowerCase()) ?? false) ||
             (contact.phone?.contains(query) ?? false);
    }).toList();
  }
}