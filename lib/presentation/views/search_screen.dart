import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/search_controller.dart' as custom;
import '../../widgets/product_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final custom.ProductSearchController searchController = Get.find<custom.ProductSearchController>();
  final TextEditingController textEditingController = TextEditingController();

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: _buildSearchField(),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextField(
        controller: textEditingController,
        autofocus: true,
        decoration: InputDecoration(
          hintText: 'Search for products...',
          border: InputBorder.none,
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _buildSuffixIcon(),
        ),
        onChanged: searchController.searchProducts,
        onSubmitted: searchController.searchProducts,
      ),
    );
  }

  Widget _buildSuffixIcon() {
    return Obx(() {
      return searchController.searchQuery.isNotEmpty
          ? IconButton(
        icon: const Icon(Icons.close, color: Colors.grey),
        onPressed: () {
          textEditingController.clear();
          searchController.clearSearch();
        },
      )
          : const SizedBox.shrink(); // Use SizedBox.shrink() instead of null
    });
  }

  Widget _buildBody() {
    return Obx(() {
      if (searchController.searchQuery.isEmpty) {
        return _buildSearchSuggestions();
      } else if (searchController.isSearching.value) {
        return const Center(child: CircularProgressIndicator());
      } else if (searchController.searchResults.isEmpty) {
        return _buildNoResults();
      } else {
        return _buildSearchResults();
      }
    });
  }

  Widget _buildSearchSuggestions() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (searchController.searchHistory.isNotEmpty) ...[
            const Text(
              'Recent Searches',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: searchController.searchHistory.map((query) {
                return InputChip(
                  label: Text(query),
                  onPressed: () {
                    textEditingController.text = query;
                    searchController.searchProducts(query);
                  },
                  onDeleted: () {
                    searchController.removeFromHistory(query);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: searchController.clearHistory,
                child: const Text('Clear History'),
              ),
            ),
            const Divider(),
          ],
          const Text(
            'Popular Searches',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: searchController.popularSearches.map((query) {
              return ActionChip(
                label: Text(query),
                onPressed: () {
                  textEditingController.text = query;
                  searchController.searchProducts(query);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          const Text(
            'Browse Categories',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildCategoryChip('Cats', Icons.pets),
                const SizedBox(width: 8),
                _buildCategoryChip('Dogs', Icons.pets),
                const SizedBox(width: 8),
                _buildCategoryChip('Birds', Icons.flag),
                const SizedBox(width: 8),
                _buildCategoryChip('Fish', Icons.water_drop),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, IconData icon) {
    return Chip(
      avatar: Icon(icon, size: 16),
      label: Text(label),
      backgroundColor: Colors.blue[50],
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            'No results found for "${searchController.searchQuery.value}"',
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          const Text(
            'Try different keywords or browse categories',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search Results (${searchController.searchResults.length})',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: searchController.searchResults.length,
              itemBuilder: (context, index) {
                return ProductCard(product: searchController.searchResults[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}