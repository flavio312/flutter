import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'core/network/http_client.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'features/authentication/presentation/providers/auth_provider.dart';
import 'features/authentication/data/datasource/auth_remote_datasource.dart';
import 'features/authentication/data/datasource/auth_local_datasource.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/domain/usecases/login_user.dart';
import 'features/authentication/domain/usecases/register_user.dart';
import 'features/authentication/domain/usecases/logout_user.dart';
import 'features/authentication/domain/usecases/get_current_user.dart';
import 'features/products/presentation/providers/product_provider.dart';
import 'features/products/data/datasource/product_remote_datasource.dart';
import 'features/products/data/datasource/camera_datasource.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/usecases/get_product.dart';
import 'features/products/domain/usecases/create_product.dart';
import 'features/products/domain/usecases/update_product.dart';
import 'features/products/domain/usecases/delete_product.dart';
import 'features/products/domain/usecases/getId_product.dart';
import 'features/products/domain/usecases/capture_product_photo.dart';
import 'features/products/domain/usecases/pick_product_photo.dart';
import 'myapp.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  final sharedPreferences = await SharedPreferences.getInstance();
  final httpClient = HttpClient(
    baseUrl: dotenv.env['API_BASE_URL']!,
  );
  final imagePicker = ImagePicker();
  final authRemoteDataSource = AuthRemoteDataSourceImpl(
    httpClient: httpClient,
  );

  final authLocalDataSource = AuthLocalDataSourceImpl(
    sharedPreferences: sharedPreferences,
  );
  final authRepository = AuthRepositoryImpl(
    remoteDataSource: authRemoteDataSource,
    localDataSource: authLocalDataSource,
  );
  final loginUser = LoginUser(authRepository);
  final registerUser = RegisterUser(authRepository);
  final logoutUser = LogoutUser(authRepository);
  final getCurrentUser = GetCurrentUser(authRepository);
  final productRemoteDataSource = ProductRemoteDataSourceImpl(
    httpClient: httpClient,
  );
  final cameraDataSource = CameraDatasource(
    picker: imagePicker,
  );
  final productRepository = ProductRepositoryImpl(
    remoteDataSource: productRemoteDataSource,
  );
  final cameraRepository = cameraDataSource;
  final getProduct = GetProduct(productRepository);
  final getProductById = GetProductById(productRepository);
  final createProduct = CreateProduct(productRepository);
  final updateProduct = UpdateProduct(productRepository);
  final deleteProduct = DeleteProduct(productRepository);
  final captureProductPhoto = CaptureProductPhoto(cameraRepository);
  final pickProductPhoto = PickProductPhoto(cameraRepository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            loginUseCase: loginUser,
            registerUseCase: registerUser,
            logoutUseCase: logoutUser,
            getCurrentUserUseCase: getCurrentUser,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductProvider(
            getProduct: getProduct,
            getProductById: getProductById,
            createProduct: createProduct,
            updateProduct: updateProduct,
            deleteProduct: deleteProduct,
            captureProductPhoto: captureProductPhoto,
            pickProductPhoto: pickProductPhoto,
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}