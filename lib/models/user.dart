class User {
  final String id;
  final String username;
  final String password;
  final String role; // "admin" atau "kasir"

  User({
    required this.id,
    required this.username,
    required this.password,
    required this.role,
  });

  // Factory constructor untuk membuat User dari JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'].toString(),
      username: json['username'] ?? '',
      password: json['password'] ?? '',
      role: json['role'] ?? 'kasir',
    );
  }

  // Method untuk convert User ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'role': role,
    };
  }

  // Method untuk cek apakah user adalah admin
  bool get isAdmin => role.toLowerCase() == 'admin';

  // Method untuk cek apakah user adalah kasir
  bool get isKasir => role.toLowerCase() == 'kasir';
}
