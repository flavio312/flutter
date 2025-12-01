import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../route/route_names.dart';

class AppNavigation {
  static void goToNamed(
      BuildContext context,
      String name, {
        Map<String, String>? pathParameters,
        Map<String, dynamic>? queryParameters,
        Object? extra,
      }) {
    context.goNamed(
      name,
      pathParameters: pathParameters ?? {},
      queryParameters: queryParameters ?? {},
      extra: extra,
    );
  }

  static void pushNamed(
      BuildContext context,
      String name, {
        Map<String, String>? pathParameters,
        Map<String, dynamic>? queryParameters,
        Object? extra,
      }) {
    context.pushNamed(
      name,
      pathParameters: pathParameters ?? {},
      queryParameters: queryParameters ?? {},
      extra: extra,
    );
  }

  static void pop(BuildContext context, {dynamic result}) {
    context.pop(result);
  }

  static void replace(BuildContext context, String name) {
    context.replaceNamed(name);
  }

  static void goToLogin(BuildContext context) {
    context.goNamed(RouteNames.login);
  }

  static void goToRegister(BuildContext context) {
    context.goNamed(RouteNames.register);
  }

  static void goToProduct(BuildContext context) {
    context.goNamed(RouteNames.product);
  }

  static void goToCreateProduct(BuildContext context) {
    context.goNamed(RouteNames.createProduct);
  }

  static void goToProductDetail(BuildContext context, int productId) {
    context.goNamed(
      RouteNames.productDetail,
      pathParameters: {'id': productId.toString()},
    );
  }
  static void goToProfile(BuildContext context) {
    context.goNamed(RouteNames.profile);
  }
}
