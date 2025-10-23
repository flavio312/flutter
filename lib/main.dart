import 'package:clases/features/products/domain/usecases/update_product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:clases/myapp.dart';
import 'core/network/http_client.dart';
import 'features/authentication/data/datasource/auth_remote_datasource.dart';
import 'features/authentication/data/datasource/auth_local_datasource.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/domain/usecases/login_user.dart';
import 'features/authentication/domain/usecases/register_user.dart';
import 'features/authentication/presentation/providers/auth_provider.dart';
import 'features/products/data/datasource/product_remote_datasource.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/usecases/get_product.dart';
import 'features/products/domain/usecases/create_product.dart';
import 'features/products/domain/usecases/delete_product.dart';
import 'features/products/presentation/providers/product_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  final httpClient = HttpClient();
  final authRemoteDataSource = AuthRemoteDataSourceImpl(httpClient: httpClient);
  final authLocalDataSource = AuthLocalDataSourceImpl(sharedPreferences: sharedPreferences);
  final authRepository = AuthRepositoryImpl(
    remoteDataSource: authRemoteDataSource,
    localDataSource: authLocalDataSource,
  );
  final productRemoteDataSource = ProductRemoteDataSourceImpl(httpClient: httpClient);
  final productRepository = ProductRepositoryImpl(
    remoteDataSource: productRemoteDataSource,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            loginUser: LoginUser(authRepository),
            registerUser: RegisterUser(authRepository),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(
            getProduct: GetProduct(productRepository),
            createProduct: CreateProduct(productRepository),
            updateProduct: UpdateProduct(productRepository),
            deleteProduct: DeleteProduct(productRepository),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}