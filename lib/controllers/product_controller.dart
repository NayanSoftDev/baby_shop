import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;
  var selectedCategory = 'All'.obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  void fetchProducts() {
    Future.delayed(const Duration(seconds: 1), () {
      products.assignAll([
        // Existing products
        Product(
          id: 1,
          name: ' Midnight Ruffle Dress',
          rating: 4.8,
          reviewCount: 2200,
          price: 28.99,
          originalPrice: 34.99,
          imageUrl: 'assets/images/phto1.jpg',
          category: ' Sleepwear',
          description: 'A dark blue layered dress with sequins and a bow, paired with a matching headband',
          ingredients: ' Taurine',
          nutritionalInfo: 'The contrast between the elegant outfit and natural setting is striking',
          weight: '4 lb (1.8 kg)',
          lifeStage: 'Adult',
          inStock: true,
          quantity: 1,
        ),
        Product(
          id: 2,
          name: 'Scarlet Charm Dress',
          rating: 4.8,
          reviewCount: 2200,
          price: 28.99,
          imageUrl: 'assets/images/baby.jpg',
          category: ' Everyday Wear',
          description: 'A red dress with ruffled sleeves and a flared skirt, ',
          ingredients: 'The child’s pose adds elegance to the studio',
          nutritionalInfo: 'Crude Protein: 30%, Crude Fat: 15%, Crude Fiber: 4.5%, Moisture: 10%',
          weight: '4 lb (1.8 kg)',
          lifeStage: 'All Life Stages',
          inStock: true,
          quantity: 1,
        ),

        // New Products - Cats Category
        Product(
          id: 3,
          name: 'Pink Blossom Bow Dress',
          rating: 4.7,
          reviewCount: 1850,
          price: 32.99,
          originalPrice: 38.99,
          imageUrl: 'assets/images/baby1.jpg',
          category: ' Celebration Wear',
          description: 'An adorable pink dress featuring short puff sleeves, a large front bow, and a soft textured fabric.',
          ingredients: 'Salmon, Sweet Potato, Potato, Salmon Meal, Canola Oil, Peas, Natural Flavor, Vitamins',
          nutritionalInfo: 'Crude Protein: 34%, Crude Fat: 17%, Crude Fiber: 3.5%, Moisture: 10%',
          weight: 'Approximately 180–220 grams',
          lifeStage: 'Adult',
          inStock: true,
          quantity: 1,
        ),
        Product(
          id: 4,
          name: 'Midnight Ruffle Dress',
          rating: 4.9,
          reviewCount: 1500,
          price: 26.99,
          imageUrl: 'assets/images/baby2.jpg',
          category: 'Formal Wear',
          description: 'A dark blue layered dress with sequins and a bow, ',
          ingredients: 'The contrast between the elegant outfit and natural setting is striking',
          nutritionalInfo: ' Crude Fiber: 3%, Moisture: 10%',
          weight: '3 lb (1.36 kg)',
          lifeStage: 'black baby dress',
          inStock: true,
          quantity: 1,
        ),

        // Dogs Category
        Product(
          id: 5,
          name: ' Crimson Petal Dress',
          rating: 4.6,
          reviewCount: 3200,
          price: 42.99,
          originalPrice: 49.99,
          imageUrl: 'assets/images/mathers.jpg',
          category: ' Festive Wear',
          description: 'A vibrant red dress with floral details and a matching headband. ',
          ingredients: 'The child stands beside a wicker basket, adding rustic charm to the scene',
          nutritionalInfo: 'Crude Protein: 26%,',
          weight: '15 lb (6.8 kg)',
          lifeStage: 'Adult',
          inStock: true,
          quantity: 1,
        ),
        Product(
          id: 6,
          name: ' Garden Fairy Gown',
          rating: 4.8,
          reviewCount: 2800,
          price: 38.99,
          imageUrl: 'assets/images/parent.jpg',
          category: ' Fantasy Wear',
          description: 'The child’s pose and natural greenery create a serene, fairy-like aesthetic',
          ingredients: 'Transparent wing-like accents on the back give it a magical, fairy-inspired look',
          nutritionalInfo: '- Fits mannequin size ~100 cm',
          weight: '12 lb (5.44 kg)',
          lifeStage: 'Puppy',
          inStock: true,
          quantity: 1,
        ),
        Product(
          id: 7,
          name: 'Golden Princess Gown',
          rating: 4.5,
          reviewCount: 1900,
          price: 45.99,
          imageUrl: 'assets/images/baby18.jpg',
          category: 'Occasion Wear',
          description: ' A yellow layered tulle gown with puffed sheer sleeves, a fitted bodice,',
          ingredients: 'Lamb, Brown Rice, Barley, Oatmeal, Lamb Meal, Canola Oil, Glucosamine, Chondroitin',
          nutritionalInfo: 'Crude Protein: 24%, Crude Fat: 12%, Crude Fiber: 5%, Moisture: 10%',
          weight: '15 lb (6.8 kg)',
          lifeStage: 'Senior',
          inStock: true,
          quantity: 1,
        ),

        // Birds Category
        Product(
          id: 8,
          name: 'Pink Blossom Dress',
          rating: 4.7,
          reviewCount: 850,
          price: 22.99,
          originalPrice: 27.99,
          imageUrl: 'assets/images/baby15.jpg',
          category: ' Party Wear',
          description: 'A frilly pink dress with bows on the sleeves and a matching headband',
          ingredients: 'Sunflower Seeds, Safflower Seeds, Pumpkin Seeds, Millet, Oats, Corn, Dried Fruits',
          nutritionalInfo: 'Crude Protein: 14%, Crude Fat: 8%, Crude Fiber: 6%, Moisture: 12%',
          weight: '2 lb (0.9 kg)',
          lifeStage: 'All Life Stages',
          inStock: true,
          quantity: 1,
        ),
        Product(
          id: 9,
          name: 'Royal Pink Lehenga',
          rating: 4.6,
          reviewCount: 620,
          price: 18.99,
          imageUrl: 'assets/images/baby14.jpg',
          category: 'Festive Wear',
          description: 'A bright pink lehenga choli with gold embroidery, paired with a dupatta and traditional jewelry.',
          ingredients: 'Canary Seed, Millet, Oat Groats, Flaxseed, Hemp Seed, Dried Vegetables',
          nutritionalInfo: 'Crude Protein: 13%, Crude Fat: 7%, Crude Fiber: 5%, Moisture: 12%',
          weight: '1.5 lb (0.68 kg)',
          lifeStage: 'All Life Stages',
          inStock: true,
          quantity: 1,
        ),

        // Fish Category
        Product(
          id: 10,
          name: 'Scarlet Charm Dress',
          rating: 4.5,
          reviewCount: 2100,
          price: 15.99,
          originalPrice: 19.99,
          imageUrl: 'assets/images/baby13.jpg',
          category: 'Formal Wear',
          description: 'A red dress with ruffled sleeves and a flared skirt, matched with red shoes and a bow. ',
          ingredients: 'Fish Meal, Wheat Flour, Soybean Meal, Shrimp Meal, Spirulina, Vitamins, Minerals',
          nutritionalInfo: 'Crude Protein: 45%, Crude Fat: 8%, Crude Fiber: 3%, Moisture: 8%',
          weight: '7 oz (200 g)',
          lifeStage: 'All Life Stages',
          inStock: true,
          quantity: 1,
        ),
        Product(
          id: 11,
          name: 'Crimson Petal Dress',
          rating: 4.4,
          reviewCount: 1750,
          price: 12.99,
          imageUrl: 'assets/images/baby8.jpg',
          category: 'Party Wear',
          description: ' A vibrant red dress with floral details and a matching headband',
          ingredients: 'Fish Meal, Wheat Germ, Soybean Meal, Corn Gluten Meal, Krill Meal, Yeast Culture',
          nutritionalInfo: 'Crude Protein: 38%, Crude Fat: 6%, Crude Fiber: 4%, Moisture: 8%',
          weight: '5 oz (140 g)',
          lifeStage: 'All Life Stages',
          inStock: true,
          quantity: 1,
        ),

        // Small Animals Category
        Product(
          id: 12,
          name: 'Sky Gingham Summer Dress',
          rating: 4.6,
          reviewCount: 930,
          price: 14.99,
          imageUrl: 'assets/images/baby9.jpg',
          category: ' Fantasy Wear',
          description: 'A light blue gingham cotton dress with front buttons, flutter sleeves, and a Peter Pan collar.',
          ingredients: 'Wheat, Corn, Sunflower Seeds, Peas, Oats, Dried Carrots, Dried Peas, Vitamins',
          nutritionalInfo: 'Crude Protein: 16%, Crude Fat: 5%, Crude Fiber: 7%, Moisture: 12%',
          weight: 'Approximately 150–180 grams.',
          lifeStage: 'All Life Stages',
          inStock: true,
          quantity: 1,
        ),
        Product(
          id: 13,
          name: ' Butterfly Bloom Dress',
          rating: 4.8,
          reviewCount: 2100,
          price: 19.99,
          originalPrice: 24.99,
          imageUrl: 'assets/images/baby10.jpg',
          category: 'Traditional Indian',
          description: 'A pink tulle gown with floral appliqués and butterfly decorations.',
          ingredients: '100% Timothy Hay',
          nutritionalInfo: 'Crude Protein: 8%, Crude Fat: 2%, Crude Fiber: 32%, Moisture: 15%',
          weight: '3 lb (1.36 kg)',
          lifeStage: 'All Life Stages',
          inStock: true,
          quantity: 1,
        ),

        // Reptiles Category
        Product(
          id: 14,
          name: ' Joyful Ruby Tulle Dress',
          rating: 4.5,
          reviewCount: 670,
          price: 24.99,
          imageUrl: 'assets/images/baby11.jpg',
          category: 'Indoor / Celebration Wear',
          description: 'A vibrant red dress made of layered tulle with floral embellishments on the bodice.',
          ingredients: 'Alfalfa Meal, Soybean Meal, Corn Gluten Meal, Dried Beet Pulp, Calcium Carbonate, Vitamins',
          nutritionalInfo: 'Crude Protein: 18%, Crude Fat: 4%, Crude Fiber: 15%, Moisture: 10%',
          weight: '8 oz (225 g)',
          lifeStage: 'baby',
          inStock: true,
          quantity: 1,
        ),

        // Accessories Category
        Product(
          id: 15,
          name: 'Scarlet Charm Dress',
          rating: 4.7,
          reviewCount: 1850,
          price: 22.99,
          originalPrice: 29.99,
          imageUrl: 'assets/images/baby12.jpg',
          category: 'Studio Portrait / Party Wear',
          description: "A red dress with ruffled sleeves and a flared skirt, matched with red shoes and a bow",
          ingredients: 'Plastic, Feathers, Catnip',
          nutritionalInfo: 'Not applicable',
          weight: 'Approximately 200–250 grams (lightweight fabric).',
          lifeStage: 'All Life Stages',
          inStock: true,
          quantity: 1,
        ),
      ]);
      isLoading.value = false;
    });
  }
  void filterByCategory(String category) {
    selectedCategory.value = category;
  }

  List<Product> get filteredProducts {
    if (selectedCategory.value == 'All') return products;
    return products.where((p) => p.category == selectedCategory.value).toList();
  }
}