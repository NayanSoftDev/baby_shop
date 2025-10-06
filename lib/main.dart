import 'package:baby_shop/presentation/screens/signin_view.dart';
import 'package:baby_shop/presentation/screens/signup_view.dart' hide SignInScreen;
import 'package:baby_shop/presentation/views/cart_screen.dart';
import 'package:baby_shop/presentation/views/home_view.dart';
import 'package:baby_shop/presentation/views/onboarding_view.dart';
import 'package:baby_shop/presentation/views/wishlist_screen.dart%20dart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/navigation_controller.dart';
import 'controllers/product_controller.dart';
import 'controllers/cart_controller.dart';
import 'controllers/search_controller.dart' as custom;
import 'controllers/notification_controller.dart';
import 'controllers/chat_controller.dart';
import 'controllers/wishlist_controller.dart';
import 'controllers/onboarding_controller.dart';
import 'controllers/auth_controller.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    Get.put(ProductController());
    Get.put(CartController());
    Get.put(NavigationController());
    Get.put(custom.ProductSearchController());
    Get.put(NotificationController());
    Get.put(ChatController());
    Get.put(WishlistController());
    Get.put(OnboardingController());
    Get.put(AuthController());

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pet Shop',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
      ),
      home: const OnboardingView(),
      getPages: [
        GetPage(name: '/', page: () => const HomeScreen()),
        GetPage(name: '/onboarding', page: () => const OnboardingView()),
        GetPage(name: '/signin', page: () => SignInScreen()),
        GetPage(name: '/signup', page: () => SignUpScreen()),
        GetPage(name: '/wishlist', page: () => WishlistScreen()),
        GetPage(name: '/cart', page: () => CartScreen()),

      ],
    );
  }
}