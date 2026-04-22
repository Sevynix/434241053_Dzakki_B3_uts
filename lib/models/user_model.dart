class UserModel {
  final String id;
  final String name;
  final String email;
  final String role; // 'user', 'helpdesk', 'admin'
  final String? avatarUrl;
  final String password;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl,
    this.password = 'password123',
  });
}
