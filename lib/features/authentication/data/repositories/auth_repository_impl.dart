import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';
import '../models/user_model.dart';
import '../models/login_request_model.dart';
import '../datasource/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Auth>> register(
      String name, String email, String password) async {
    try {
      final authModel = AuthModel(
        id: 0,
        name: name,
        email: email,
        password: password,
      );
      final createdUser = await remoteDataSource.register(authModel);
      return Right(createdUser);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> login(String email, String password) async {
    try {
      final request = LoginRequestModel(email: email, password: password);
      final loginResponse = await remoteDataSource.login(request);

      await localDataSource.saveToken(loginResponse.token);

      return Right(loginResponse.token);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
