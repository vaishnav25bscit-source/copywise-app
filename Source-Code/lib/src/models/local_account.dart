import 'dart:convert';

class LocalAccount {
  const LocalAccount({
    required this.email,
    required this.displayName,
    required this.passwordHash,
    required this.salt,
    required this.createdAt,
  });

  final String email;
  final String displayName;
  final String passwordHash;
  final String salt;
  final DateTime createdAt;

  Map<String, dynamic> toMap() => {
        'email': email,
        'displayName': displayName,
        'passwordHash': passwordHash,
        'salt': salt,
        'createdAt': createdAt.toIso8601String(),
      };

  factory LocalAccount.fromMap(Map<String, dynamic> map) {
    return LocalAccount(
      email: (map['email'] as String? ?? '').trim().toLowerCase(),
      displayName: map['displayName'] as String? ?? 'CopyWise User',
      passwordHash: map['passwordHash'] as String? ?? '',
      salt: map['salt'] as String? ?? '',
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory LocalAccount.fromJson(String source) =>
      LocalAccount.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
