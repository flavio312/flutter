import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUser implements UseCase<User, RegisterParams> {
  final AuthRepository repository;

  RegisterUser(this.repository);

  @override
  Future<Either<Failure, User>> call(RegisterParams params) async {
    return await repository.register(
      params.username,
      params.email,
      params.password,
      params.fullName,
      params.phoneNumber,
      params.avatarUrl,
    );
  }
}

class RegisterParams {
  final String username;
  final String email;
  final String password;
  final String fullName;
  final String phoneNumber;
  final String avatarUrl;

  RegisterParams({
    required this.username,
    required this.email,
    required this.password,
    required this.fullName,
    required this.phoneNumber,
    required this.avatarUrl
  });
}