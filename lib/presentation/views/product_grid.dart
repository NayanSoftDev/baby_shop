import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../../widgets/product_card.dart';


class ProductGrid extends StatelessWidget {
  final int? itemCount;

  const ProductGrid({super.key, this.itemCount});

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.find<ProductController>();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final productsToShow = itemCount != null
          ? controller.filteredProducts.take(itemCount!).toList()
          : controller.filteredProducts;

      if (productsToShow.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.search_off, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                'No products found in ${controller.selectedCategory.value} category',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  controller.filterByCategory('All');
                },
                child: const Text('View All Products'),
              ),
            ],
          ),
        );
      }

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 10,
          childAspectRatio: 0.7,
        ),
        itemCount: productsToShow.length,
        itemBuilder: (context, index) {
          return ProductCard(product: productsToShow[index]);
        },
      );
    });
  }
}