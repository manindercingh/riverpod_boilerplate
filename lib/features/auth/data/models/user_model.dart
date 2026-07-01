class UserModel {
  const UserModel({this.id, this.name, this.email, this.token});

  final String? id;
  final String? name;
  final String? email;
  final String? token;

  factory UserModel.fromJson(dynamic json) {
    if (json is! Map) return const UserModel();

    final userJson = json['user'] is Map ? json['user'] as Map : json;

    return UserModel(
      id: userJson['id']?.toString(),
      name: userJson['name']?.toString(),
      email: userJson['email']?.toString(),
      token: json['token']?.toString() ?? userJson['token']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (token != null) 'token': token,
    };
  }
}
