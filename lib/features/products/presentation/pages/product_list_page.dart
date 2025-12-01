import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import '../../../../core/route/app_navigation.dart';
import '../../../authentication/presentation/providers/auth_provider.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({Key? key}) : super(key: key);

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
          () => context.read<ProductProvider>().loadProduct(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis productos'),
        actions: [
          PopupMenuButton<String>(
            icon: Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                return CircleAvatar(
                  child: Text(
                    authProvider.user?.username.substring(0, 1).toUpperCase()
                        ?? 'U',
                  ),
                );
              },
            ),
            itemBuilder: (context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person),
                    SizedBox(width: 8),
                    Text('Perfil'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text('Cerrar Sesión'),
                  ],
                ),
              ),
            ],
            onSelected: (String value) {
              if (value == 'profile') {
                AppNavigation.goToProfile(context);
              } else if (value == 'logout') {
                context.read<AuthProvider>().logout();
              }
            },
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.product.length,
            itemBuilder: (context, index) {
              return ProductCard(
                product: provider.product[index],
                onTap: () {
                  AppNavigation.goToProductDetail(
                    context,
                    provider.product[index].id,
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          AppNavigation.goToCreateProduct(context);
        },
        icon: const Icon(Icons.add),
        label: const Text('Nuevo produto'),
      ),
    );
  }
}