import 'package:share_plus/share_plus.dart';
import '../models/product_model.dart';

class ShareService {
  static void shareProduct(Product product) {
    final String text = '''
Check out this amazing pet product! 🐾

${product.name}
⭐ ${product.rating} (${product.reviewCount} reviews)
💰 Price: \$${product.price}${product.hasDiscount ? ' (Was: \$${product.originalPrice})' : ''}

${product.description}

Available at Pet Shop App!
''';

    Share.share(
      text,
      subject: 'Amazing Pet Product: ${product.name}',
    );
  }

  static void shareApp() {
    const String text = '''
Discover amazing products for your pets! 🐶🐱🐦

Pet Shop App has everything you need for your furry friends:
- Premium pet food
- Toys and accessories
- Health products
- And much more!

Download now and get 25% off your first order! 🎉
''';

    Share.share(
      text,
      subject: 'Check out Pet Shop App for all your pet needs!',
    );
  }
}