import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/category_item.dart';


class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Categories'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
          children: [
            CategoryCard(
              icon: Icons.pets,
              label: ' Celebration Wear',
              color: Colors.blue,
            ),
            const CategoryCard(
              icon: Icons.pets,
              label: ' Formal Wear',
              color: Colors.orange,
            ),
            const CategoryCard(
              icon: Icons.flag,
              label: ' Festive Wear',
              color: Colors.green,
            ),
            const CategoryCard(
              icon: Icons.water_drop,
              label: 'Fantasy Wear',
              color: Colors.purple,
            ),
            const CategoryCard(
              icon: Icons.medical_services,
              label: 'Occasion Wear',
              color: Colors.red,
            ),
            const CategoryCard(
              icon: Icons.local_offer,
              label: 'Party Wear',
              color: Colors.amber,
            ),
            const CategoryCard(
              icon: Icons.bed,
              label: ' Festive Wear',
              color: Colors.brown,
            ),
            const CategoryCard(
              icon: Icons.toys,
              label: ' Formal Wear',
              color: Colors.pink,
            ),
            const CategoryCard(
              icon: Icons.restaurant,
              label: 'Party Wear',
              color: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }
}

