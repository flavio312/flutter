import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  static const CACHED_TOKEN = "CACHED_TOKEN";

  @override
  Future<void> saveToken(String token) async {
    await sharedPreferences.setString(CACHED_TOKEN, token);
  }

  @override
  Future<String?> getToken() async {
    return sharedPreferences.getString(CACHED_TOKEN);
  }

  @override
  Future<void> clearToken() async {
    await sharedPreferences.remove(CACHED_TOKEN);
  }
}