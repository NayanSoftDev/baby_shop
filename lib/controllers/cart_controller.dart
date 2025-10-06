import 'package:get/get.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  var cartItems = <Product>[].obs;
  var total = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    ever(cartItems, (_) => calculateTotal());
  }

  void addToCart(Product product) {
    cartItems.add(product);
    calculateTotal();
    Get.snackbar(
      'Added to Cart',
      '${product.name} added to your cart',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void removeFromCart(Product product) {
    cartItems.remove(product);
    calculateTotal();
  }

  void calculateTotal() {
    total.value = cartItems.fold(0.0, (sum, item) => sum + item.price);
  }

  void clearCart() {
    cartItems.clear();
    calculateTotal();
  }
}