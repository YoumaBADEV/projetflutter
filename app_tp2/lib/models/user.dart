class User {
  final String id;
  final String name;
  final String email;
  final bool isAdmin;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.isAdmin = false,
  }) {
    if (email.isEmpty || !email.contains('@')) {
      throw ArgumentError('Adresse email invalide.');
    }
  }

  factory User.fromMap(Map<String, dynamic> data) {
    return User(
      id: data['id'] as String,
      name: data['name'] as String,
      email: data['email'] as String,
      isAdmin: data['isAdmin'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'isAdmin': isAdmin,
    };
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, isAdmin: $isAdmin)';
  }
}