import 'package:flutter/material.dart';
import '../models/user.dart';

class UserProvider extends ChangeNotifier {
  User? _currentUser;

  User? get currentUser => _currentUser;

  UserProvider() {
    _initializeCurrentUser();
  }

  void _initializeCurrentUser() {
    _currentUser = User(
      id: '1',
      name: '我',
      avatar: 'assets/images/avatar_placeholder.svg',
      wechatId: 'my_wechat_id',
      phone: '13800138000',
      region: '北京',
      signature: '保持热爱，奔赴山海',
      qrCode: 'qr_code_data',
    );
  }

  void updateUser(User user) {
    _currentUser = user;
    notifyListeners();
  }

  void updateAvatar(String avatarUrl) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(avatar: avatarUrl);
      notifyListeners();
    }
  }

  void updateSignature(String signature) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(signature: signature);
      notifyListeners();
    }
  }

  void updateName(String name) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(name: name);
      notifyListeners();
    }
  }
}