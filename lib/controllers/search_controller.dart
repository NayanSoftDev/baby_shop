import 'package:get/get.dart';
import '../models/product_model.dart';
import './product_controller.dart';

// Renamed to avoid conflict with Flutter's SearchController
class ProductSearchController extends GetxController {
  var searchQuery = ''.obs;
  var searchResults = <Product>[].obs;
  var searchHistory = <String>[].obs;
  var isSearching = false.obs;
  var popularSearches = <String>[
    'Chicken Recipe',
    'Cat Food',
    'Dog Food',
    'Bird Seed',
    'Fish Flakes',
    'Pet Bed',
    'Toys'
  ].obs;

  @override
  void onInit() {
    super.onInit();
    // Load search history from local storage if needed
  }

  void searchProducts(String query) {
    searchQuery.value = query;
    isSearching.value = true;

    if (query.isEmpty) {
      searchResults.clear();
      isSearching.value = false;
      return;
    }

    final ProductController productController = Get.find<ProductController>();
    final allProducts = productController.products;

    // Filter products based on search query
    final results = allProducts.where((product) =>
        product.name.toLowerCase().contains(query.toLowerCase())).toList();

    searchResults.assignAll(results);

    // Add to search history if not already present and not empty
    if (query.isNotEmpty && !searchHistory.contains(query)) {
      searchHistory.insert(0, query);
      // Keep only last 5 searches
      if (searchHistory.length > 5) {
        searchHistory.removeLast();
      }
    }

    isSearching.value = false;
  }

  void clearSearch() {
    searchQuery.value = '';
    searchResults.clear();
    isSearching.value = false;
  }

  void removeFromHistory(String query) {
    searchHistory.remove(query);
  }

  void clearHistory() {
    searchHistory.clear();
  }
}