import 'package:flutter/material.dart';
import 'package:miniecommerce/core/widgets/cart_budge_icon.dart';
import 'package:provider/provider.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/dashboard_screen.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/favorite_list_screen.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/product_cart_screen.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/profile_screen.dart';
import '../../controller/bottomnav_provider.dart';
import '../../core/theme/app_colors.dart';

class BottomNavigationBarScreen extends StatelessWidget {
  const BottomNavigationBarScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final navProvider = Provider.of<BottomNavProvider>(context);

    List<Widget> pages = [
      DashboardScreen(),
      ProductCartScreen(),
      FavoriteListScreen(),
      ProfileScreen()
    ];

    return Scaffold(
      body: pages[navProvider.currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        currentIndex: navProvider.currentIndex,

        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          const BottomNavigationBarItem(icon: CartBadgeIcon(), label: ""),
          const BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ""),
          const BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],

        onTap: (index) {
          navProvider.changeIndex(index);
        },
      ),
    );
  }
}
