import 'product_model.dart';

class WishlistItem {
  final Product product;
  final DateTime addedDate;

  WishlistItem({
    required this.product,
    required this.addedDate,
  });
}