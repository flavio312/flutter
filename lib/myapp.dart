import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/route/app_router.dart';
import 'features/authentication/presentation/providers/auth_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final appRouter = AppRouter(authProvider);

    return MaterialApp.router(
      title: 'Gestor de Productos',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter.router,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
    );
  }
}