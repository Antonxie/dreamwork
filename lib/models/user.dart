class User {
  final String id;
  final String name;
  final String avatar;
  final String? wechatId;
  final String? phone;
  final String? email;
  final String? region;
  final String? signature;
  final String? qrCode;
  final bool isOnline;

  User({
    required this.id,
    required this.name,
    required this.avatar,
    this.wechatId,
    this.phone,
    this.email,
    this.region,
    this.signature,
    this.qrCode,
    this.isOnline = true,
  });

  User copyWith({
    String? id,
    String? name,
    String? avatar,
    String? wechatId,
    String? phone,
    String? email,
    String? region,
    String? signature,
    String? qrCode,
    bool? isOnline,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      wechatId: wechatId ?? this.wechatId,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      region: region ?? this.region,
      signature: signature ?? this.signature,
      qrCode: qrCode ?? this.qrCode,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}