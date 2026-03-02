class Member {
  const Member({
    this.id,
    required this.fullName,
    required this.phone,
    required this.createdAt,
  });

  final int? id;
  final String fullName;
  final String phone;
  final DateTime createdAt;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'full_name': fullName,
      'phone': phone,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Member.fromMap(Map<String, Object?> map) {
    return Member(
      id: map['id'] as int?,
      fullName: map['full_name'] as String,
      phone: map['phone'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
