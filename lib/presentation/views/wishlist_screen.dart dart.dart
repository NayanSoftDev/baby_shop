import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/wishlist_controller.dart';
import '../../widgets/product_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WishlistController wishlistController = Get.find<WishlistController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          Obx(() => wishlistController.wishlistItems.isNotEmpty
              ? IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              wishlistController.clearWishlist();
              Get.snackbar(
                'Wishlist Cleared',
                'All items removed from wishlist',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            tooltip: 'Clear Wishlist',
          )
              : const SizedBox()),
        ],
      ),
      body: Obx(() {
        if (wishlistController.wishlistItems.isEmpty) {
          return _buildEmptyWishlist();
        }
        return _buildWishlistItems(wishlistController);
      }),
    );
  }

  Widget _buildEmptyWishlist() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.favorite_border,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          const Text(
            'Your wishlist is empty',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the heart icon to add products to your wishlist',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Get.back();
            },
            child: const Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistItems(WishlistController controller) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.7,
      ),
      itemCount: controller.wishlistItems.length,
      itemBuilder: (context, index) {
        final wishlistItem = controller.wishlistItems[index];
        return ProductCard(product: wishlistItem.product);
      },
    );
  }
}