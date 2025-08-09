class Contact {
  final String id;
  final String name;
  final String avatar;
  final String? nickname;
  final String? phone;
  final String? email;
  final String? region;
  final String? signature;
  final bool isStarred;
  final bool isBlocked;
  final DateTime? lastSeen;
  final String? remark;

  Contact({
    required this.id,
    required this.name,
    required this.avatar,
    this.nickname,
    this.phone,
    this.email,
    this.region,
    this.signature,
    this.isStarred = false,
    this.isBlocked = false,
    this.lastSeen,
    this.remark,
  });

  Contact copyWith({
    String? id,
    String? name,
    String? avatar,
    String? nickname,
    String? phone,
    String? email,
    String? region,
    String? signature,
    bool? isStarred,
    bool? isBlocked,
    DateTime? lastSeen,
    String? remark,
  }) {
    return Contact(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      nickname: nickname ?? this.nickname,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      region: region ?? this.region,
      signature: signature ?? this.signature,
      isStarred: isStarred ?? this.isStarred,
      isBlocked: isBlocked ?? this.isBlocked,
      lastSeen: lastSeen ?? this.lastSeen,
      remark: remark ?? this.remark,
    );
  }

  String get displayName => remark?.isNotEmpty == true ? remark! : name;
}