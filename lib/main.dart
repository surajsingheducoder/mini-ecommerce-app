import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:miniecommerce/controller/dashboard_provider.dart';
import 'package:miniecommerce/controller/search_provider.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/bottom_navigation.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/dashboard_screen.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/profile_screen.dart';
import 'package:miniecommerce/view/login_screen.dart';
import 'package:miniecommerce/view/bottom_navigation_bar/product_cart_screen.dart';
import 'package:miniecommerce/view/splash_screen.dart';
import 'package:provider/provider.dart';
import 'controller/bottomnav_provider.dart';
import 'controller/cart_provider.dart';
import 'controller/internet_provider.dart';
import 'controller/product_details_provider.dart';
import 'core/widgets/internet_check.dart';

void main(){
  runApp(
      MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => BottomNavProvider()),
            ChangeNotifierProvider(create: (_) => DashboardProvider()),
            ChangeNotifierProvider(create: (_) => CartProvider()),
            ChangeNotifierProvider(create: (_) => InternetProvider()),
            ChangeNotifierProvider(create: (_) => ProductDetailsProvider()),
            ChangeNotifierProvider(create: (_) => SearchProvider()),
          ],
          child: MyApp()),
  );
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      builder: (context, child) {
        return InternetWrapper(child: child!);
      },

      initialRoute: '/',
      routes: {
        '/': (_) => SplashScreen(),
        '/login': (_) => LoginScreen(),
        '/bottom navigation': (_) => BottomNavigationBarScreen(),
        '/dashboard': (_) => DashboardScreen(),
        '/cart': (_) => ProductCartScreen(),
        '/profile': (_) => ProfileScreen(),
      },
    );
  }
}
