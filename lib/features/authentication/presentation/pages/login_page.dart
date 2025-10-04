import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/login_forms.dart';
import '../providers/auth_provider.dart';
import 'package:provider/provider.dart';
import 'register_page.dart';
import '../../../products/presentation/pages/product_list_page.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (authProvider.message != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(authProvider.message!)),
        );
        authProvider.message = null;
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoginForms(
              emailController: emailController,
              passwordController: passwordController,
            ),
            const SizedBox(height: 20),
            if (authProvider.isLoading) const CircularProgressIndicator(),
            if (!authProvider.isLoading)
              CustomButton(
                text: "Ingresar",
                onPressed: () async {
                  await authProvider.login(
                    emailController.text.trim(),
                    passwordController.text.trim(),
                  );
                  if (authProvider.userToken != null) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const ProductListPage()),
                    );
                    // Navigator.pushReplacementNamed(context, '/products');
                  }
                },
              ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterPage()),
                );
              },
              child: const Text("¿No tienes cuenta? Regístrate"),
            )
          ],
        ),
      ),
    );
  }
}