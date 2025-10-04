import 'package:clases/core/error/exceptions.dart';
import 'package:clases/core/network/http_client.dart';
import 'package:clases/features/authentication/data/models/user_model.dart';
import '../models/login_response_model.dart';
import '../models/login_request_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthModel> register(AuthModel auth);
  Future<LoginResponseModel> login(LoginRequestModel request);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final HttpClient httpClient;

  AuthRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<AuthModel> register(AuthModel auth) async {
    try {
      final response = await httpClient.post(
        endpoint: '/auth/register',
        body: auth.toJson(),
      );

      final userJson = response['user'];
      return AuthModel.fromJson(userJson);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    try {
      final response = await httpClient.post(
        endpoint: '/auth/login',
        body: request.toJson(),
      );
      return LoginResponseModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}