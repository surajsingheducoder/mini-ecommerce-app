import 'package:flutter/material.dart';
import 'package:miniecommerce/core/theme/app_colors.dart';
import 'package:miniecommerce/core/widgets/shimmers/product_shimmer.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/product_details_screen.dart';
import '../../core/widgets/product_card.dart';
import '../../models/product_model.dart';
import '../../services/api_service.dart';

class ProductListScreen extends StatefulWidget {

  final String category;

  const ProductListScreen({super.key, required this.category});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {

  final api = ApiService();
  late Future<List<ProductModel>> productsFuture;

  @override
  void initState() {
    super.initState();
    productsFuture =
        api.getProductsByCategory(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(widget.category.toLowerCase()),
      ),

      body: FutureBuilder<List<ProductModel>>(
        future: productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const ProductShimmer();
          }

          final products = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: products.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: .75,
            ),
            itemBuilder: (context, index) {

              final product = products[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailsScreen(productId: product.id),
                    ),
                  );
                },
                child: ProductCard(
                  title: product.title,
                  price: "\$${product.price}",
                  image: product.image,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
