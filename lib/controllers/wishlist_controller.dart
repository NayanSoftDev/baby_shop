import 'package:get/get.dart';
import '../models/product_model.dart';
import '../models/wishlist_model.dart';

class WishlistController extends GetxController {
  var wishlistItems = <WishlistItem>[].obs;

  // Check if a product is in wishlist
  bool isProductInWishlist(int productId) {
    return wishlistItems.any((item) => item.product.id == productId);
  }

  // Add product to wishlist
  void addToWishlist(Product product) {
    if (!isProductInWishlist(product.id)) {
      wishlistItems.add(WishlistItem(
        product: product,
        addedDate: DateTime.now(),
      ));
      Get.snackbar(
        'Added to Wishlist',
        '${product.name} added to your wishlist',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } else {
      Get.snackbar(
        'Already in Wishlist',
        '${product.name} is already in your wishlist',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  // Remove product from wishlist
  void removeFromWishlist(int productId) {
    wishlistItems.removeWhere((item) => item.product.id == productId);
    Get.snackbar(
      'Removed from Wishlist',
      'Product removed from your wishlist',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  // Toggle wishlist status
  void toggleWishlist(Product product) {
    if (isProductInWishlist(product.id)) {
      removeFromWishlist(product.id);
    } else {
      addToWishlist(product);
    }
  }

  // Clear entire wishlist
  void clearWishlist() {
    wishlistItems.clear();
  }

  // Get wishlist count
  int get wishlistCount => wishlistItems.length;
}