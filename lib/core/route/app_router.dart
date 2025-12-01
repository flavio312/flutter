import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/authentication/presentation/providers/auth_provider.dart';
import '../../features/authentication/presentation/pages/login_page.dart';
import '../../features/authentication/presentation/pages/register_page.dart';
import '../../features/authentication/presentation/pages/splash_page.dart';
import '../../features/products/presentation/pages/product_list_page.dart';
import '../../features/products/presentation/pages/product_form_page.dart';
import '../../features/products/presentation/pages/product_details.page.dart';
import '../../features/authentication/presentation/pages/profile_page.dart';
import '../widgets/error_page.dart';
import 'route_names.dart';

class AppRouter {
  final AuthProvider authProvider;

  AppRouter(this.authProvider);

  late final GoRouter router = GoRouter(
    refreshListenable: authProvider,
    initialLocation: '/splash',
    debugLogDiagnostics: true,

    redirect: (BuildContext context, GoRouterState state) {
      final isLoading = authProvider.isLoading;
      final isAuthenticated = authProvider.isAuthenticated;

      final isSplash = state.matchedLocation == '/splash';
      final isLogin = state.matchedLocation == '/login';
      final isRegister = state.matchedLocation == '/register';

      if (isLoading) {
        return isSplash ? null : '/splash';
      }

      if (!isAuthenticated) {
        if (isLogin || isRegister) return null;
        return '/login';
      }

      if (isLogin || isRegister || isSplash) {
        return '/product';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/splash',
        name: RouteNames.splash,
        builder: (context, state) => const SplashPage(),
      ),

      GoRoute(
        path: '/login',
        name: RouteNames.login,
        builder: (context, state) => const LoginPage(),
      ),

      GoRoute(
        path: '/register',
        name: RouteNames.register,
        builder: (context, state) => RegisterPage(),
      ),

      GoRoute(
        path: '/product',
        name: RouteNames.product,
        builder: (context, state) => const ProductListPage(),
        routes: [
          GoRoute(
            path: 'create',
            name: RouteNames.createProduct,
            builder: (context, state) => const ProductFormPage(),
          ),
          GoRoute(
            path: ':id',
            name: RouteNames.productDetail,
            builder: (context, state) {
              final productId = state.pathParameters['id']!;
              return ProductDetailPage(productId: int.parse(productId));
            },
          ),
        ],
      ),

      GoRoute(
        path: '/profile',
        name: RouteNames.profile,
        builder: (context, state) => const ProfilePage(),
      )
    ],
    errorBuilder: (context, state) => ErrorPage(error: state.error),
  );
}
