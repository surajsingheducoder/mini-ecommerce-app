import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/product_details_screen.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/productlist_screen.dart';
import 'package:provider/provider.dart';
import '../../controller/dashboard_provider.dart';
import '../../controller/search_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/banner_slider.dart';
import '../../core/widgets/category_item.dart';
import '../../core/widgets/product_card.dart';
import '../../core/widgets/search_bar.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/shimmers/category_shimmer.dart';
import '../../core/widgets/shimmers/product_shimmer.dart';
import '../search_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {


  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final provider = context.read<DashboardProvider>();

      if (provider.categories.isEmpty) {
        provider.loadCategories();
      }

      if (provider.products.isEmpty) {
        provider.loadAllProducts(context);
      }
    });
  }



  String formatCategory(String category) {
    if (category.isEmpty) return "";
    return category[0].toUpperCase() + category.substring(1);
  }

  IconData getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case "electronics":
        return Icons.devices;
      case "jewelery":
        return Icons.diamond;
      case "men's clothing":
        return Icons.checkroom;
      case "women's clothing":
        return Icons.shopping_bag;
      case "all":
        return Icons.apps;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<DashboardProvider>();

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {

        if (didPop) return;

        _handleBack(context);
      },
      child: Scaffold(
        backgroundColor: AppColors.white,

        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.lightGrey,
                      child: Icon(Icons.grid_view, color: AppColors.grey),
                    ),
                    CircleAvatar(
                      backgroundColor: AppColors.lightGrey,
                      child: Icon(Icons.notifications_none, color: AppColors.grey),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                SearchBarWidget(
                  onTap: () {

                    final dashboardProvider =
                    context.read<DashboardProvider>();

                    context.read<SearchProvider>()
                        .setProducts(dashboardProvider.products);

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SearchScreen()),
                    );
                  },
                ),



                const SizedBox(height: 20),

                BannerSlider(),

                const SizedBox(height: 24),

                provider.isLoadingCategories
                    ? const CategoryShimmer()
                    : SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: provider.categories.length + 1,
                    itemBuilder: (context, index) {

                      final category =
                      index == 0 ? "all" : provider.categories[index - 1];

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () {

                            provider.selectCategory(category);

                            if (category != "all") {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ProductListScreen(category: category),
                                ),
                              ).then((_) {
                                provider.resetCategory();
                              });
                            }
                          },
                          child: CategoryItem(
                            icon: getCategoryIcon(category),
                            title: formatCategory(category),
                            isSelected:
                            provider.selectedCategory == category,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                if (provider.selectedCategory == "all") ...[
                  const SizedBox(height: 20),
                  const SectionHeader(title: "Special For You"),
                  const SizedBox(height: 20),

                  provider.isLoadingProducts
                      ? const ProductShimmer()
                      : GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.products.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: .75,
                    ),
                    itemBuilder: (context, index) {

                      final product = provider.products[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductDetailsScreen(productId: product.id),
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
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  DateTime? lastBackPressTime;

  void _handleBack(BuildContext context) {

    final now = DateTime.now();

    if (lastBackPressTime == null ||
        now.difference(lastBackPressTime!) > const Duration(seconds: 2)) {

      lastBackPressTime = now;

      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Press back again to exit"),
          duration: Duration(seconds: 2),
        ),
      );

    } else {

     SystemNavigator.pop();

    }
  }


}
