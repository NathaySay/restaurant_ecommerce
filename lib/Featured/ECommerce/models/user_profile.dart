import 'package:material_ui/material_ui.dart';

@immutable
class UserProfile {
  const UserProfile({
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.bio,
    this.membership = 'GOLD MEMBER',
  });

  final String name;
  final String username;
  final String email;
  final String phone;
  final String bio;
  final String membership;

  String get initials {
    if (name.trim().isEmpty) return 'BD';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  UserProfile copyWith({
    String? name,
    String? username,
    String? email,
    String? phone,
    String? bio,
    String? membership,
  }) {
    return UserProfile(
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      membership: membership ?? this.membership,
    );
  }
}
