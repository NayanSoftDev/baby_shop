class Product {
  final int id;
  final String name;
  final double rating;
  final int reviewCount;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final String category;
  final String description;
  final String ingredients;
  final String nutritionalInfo;
  final String weight;
  final String lifeStage;
  final bool inStock;
  final int quantity;

  Product({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviewCount,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.nutritionalInfo,
    required this.weight,
    required this.lifeStage,
    this.inStock = true,
    this.quantity = 1,
  });

  bool get hasDiscount => originalPrice != null;
  double get discountPercentage => hasDiscount ? ((originalPrice! - price) / originalPrice! * 100) : 0;
}