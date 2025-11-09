import '../../domain/entities/user.dart';

class UserModel extends User {
  final String? token;

  const UserModel({
    required super.id,
    required super.email,
    super.name,
    super.isEmailVerified = false,
    this.token,
  });

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    bool? isEmailVerified,
    String? token,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      token: token ?? this.token,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Handle nested user structure from API response
    final userData = json['user'] as Map<String, dynamic>? ?? json;
    return UserModel(
      id: userData['id'] as String,
      email: userData['email'] as String,
      name: userData['name'] as String?,
      isEmailVerified: userData['isEmailVerified'] as bool? ?? false,
      token: json['accessToken'] as String? ?? json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      if (token != null) 'token': token,
    };
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      name: user.name,
      isEmailVerified: user.isEmailVerified,
    );
  }
}

