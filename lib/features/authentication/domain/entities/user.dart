import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String username;
  final String email;
  final String password;
  final String fullName;
  final String phoneNumber;
  final String? avatarUrl;

  const User({
    required this.id,
    required this.username,
    required this.email,
    required this.password,
    required this.fullName,
    required this.phoneNumber,
    this.avatarUrl,
  });

  @override
  List<Object?> get props => [
    id,
    username,
    email,
    password,
    fullName,
    phoneNumber,
    avatarUrl
  ];
}