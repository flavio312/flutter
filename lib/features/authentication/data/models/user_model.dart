import '../../domain/entities/user.dart';

class AuthModel extends Auth{
  const AuthModel({
    required super.id,
    required super.name,
    required super.email,
    required super.password,
    super.token,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson(){
    return{
      'name':name,
      'email':email,
      'password': password,
    };
  }
}