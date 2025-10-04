import 'package:equatable/equatable.dart';

class Auth extends Equatable{
  final int id;
  final String name;
  final String email;
  final String password;
  final String? token;

  const Auth ({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.token,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    password,
    token,
  ];
}