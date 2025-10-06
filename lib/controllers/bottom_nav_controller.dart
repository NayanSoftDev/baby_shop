// lib/views/bottom_navigation.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/navigation_controller.dart';
import '../presentation/views/cart_screen.dart';
import '../presentation/views/chat_contacts_screen.dart';
import '../presentation/views/profile_screen.dart';
import '../presentation/views/wishlist_screen.dart dart.dart';


class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController controller = Get.find<NavigationController>();

    return Obx(
          () => BottomNavigationBar(
        currentIndex: controller.currentIndex.value,
        onTap: (index) {
          controller.changePage(index);
          _navigateToScreen(index);
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _navigateToScreen(int index) {
    switch (index) {
      case 0: // Home
        if (Get.currentRoute != '/') {
          Get.until((route) => Get.currentRoute == '/');
        }
        break;
      case 1: // Cart
        Get.to(() => const CartScreen());
        break;
      case 2: // Wishlist
        Get.to(() => WishlistScreen());
        break;
      case 3: // Chat
        Get.to(() => ChatContactsScreen());
        break;
      case 4: // Profile
        Get.to(() => const ProfileScreen());
        break;
    }
  }
}