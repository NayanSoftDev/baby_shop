import 'package:baby_shop/presentation/views/product_grid.dart';
import 'package:baby_shop/presentation/views/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/bottom_nav_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/navigation_controller.dart';
import '../../controllers/notification_controller.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/search_controller.dart' as custom;
import '../../widgets/category_item.dart';
import '../../widgets/promo_banner.dart';
import 'all_products_screen.dart';
import 'cart_screen.dart';
import 'categories_screen.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NavigationController navController = Get.find<NavigationController>();
  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();

    ever(navController.currentIndex, (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  void _openMobileScanner() {
    Get.to(() => _ScannerScreen());
  }

  void _processBarcode(String barcodeData) {
    Get.dialog(
      AlertDialog(
        title: const Text('Scan Result'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Scanned Data: $barcodeData'),
            const SizedBox(height: 16),
            Text(
              'Type: ${_getBarcodeType(barcodeData)}',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();

              _openMobileScanner();
            },
            child: const Text('Scan Again'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();

              _handleBarcodeData(barcodeData);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  String _getBarcodeType(String data) {
    if (RegExp(r'^[0-9]{12,13}$').hasMatch(data)) {
      return 'Product Barcode (UPC/EAN)';
    } else if (data.startsWith('http')) {
      return 'URL';
    } else if (data.contains('product') || data.contains('item')) {
      return 'Product Code';
    } else if (RegExp(r'^[A-Za-z0-9+/]+={0,2}$').hasMatch(data) && data.length > 20) {
      return 'QR Code';
    } else {
      return 'Text/Code';
    }
  }

  void _handleBarcodeData(String barcodeData) {
    if (barcodeData.startsWith('http')) {
      Get.snackbar(
        'URL Found',
        'Opening: ${barcodeData.substring(0, 30)}...',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } else if (RegExp(r'^[0-9]{12,13}$').hasMatch(barcodeData)) {
      Get.snackbar(
        'Product Barcode',
        'Barcode: $barcodeData',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
      _searchProductByBarcode(barcodeData);
    } else {
      Get.snackbar(
        'Scan Successful',
        'Data: ${barcodeData.length > 50 ? '${barcodeData.substring(0, 50)}...' : barcodeData}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }

  void _searchProductByBarcode(String barcode) {
    Get.snackbar(
      'Searching Product',
      'Looking for product with barcode: $barcode',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();
    final AuthController authController = Get.find<AuthController>();
    final CartController cartController = Get.find<CartController>();
    final NavigationController navController = Get.find<NavigationController>();
    final custom.ProductSearchController searchController = Get.find<custom.ProductSearchController>();
    final NotificationController notificationController = Get.find<NotificationController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!authController.isLoggedIn.value) {
        Get.offAllNamed('/signin');
      }
    });

    if (!authController.isLoggedIn.value) {
      Future.delayed(Duration.zero, () {
        Get.offAllNamed('/signin');
      });
      return _buildLoadingScreen();
    }

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.qr_code_rounded, size: 30),
              onPressed: _openMobileScanner,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              tooltip: 'Scan Barcode/QR Code',
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Get.to(() => const SearchScreen());
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none),
                onPressed: () {
                  Get.to(() => NotificationsScreen());
                },
              ),
              Obx(() => notificationController.unreadCount.value > 0
                  ? Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 14,
                    minHeight: 14,
                  ),
                  child: Text(
                    notificationController.unreadCount.value.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
                  : const SizedBox()),
            ],
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  Get.to(() => const CartScreen());
                },
              ),
              Obx(() => cartController.cartItems.isNotEmpty
                  ? Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 14,
                    minHeight: 14,
                  ),
                  child: Text(
                    cartController.cartItems.length.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
                  : const SizedBox()),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PromotionBanner(),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Categories',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.to(() => const CategoriesScreen());
                    },
                    child: const Text('See All'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryCard(
                      icon: Icons.pets,
                      label: ' Occasion Wear',
                      color: Colors.blue,
                    ),
                    SizedBox(width: 12),
                    CategoryCard(
                      icon: Icons.pets,
                      label: 'Fantasy Wear',
                      color: Colors.orange,
                    ),
                    SizedBox(width: 12),
                    CategoryCard(
                      icon: Icons.flag,
                      label: ' Festive Wear',
                      color: Colors.green,
                    ),
                    SizedBox(width: 12),
                    CategoryCard(
                      icon: Icons.water_drop,
                      label: 'Formal Wear',
                      color: Colors.purple,
                    ),
                    SizedBox(width: 12),
                    CategoryCard(
                      icon: Icons.medical_services,
                      label: 'Celebration Wear',
                      color: Colors.red,
                    ),
                    SizedBox(width: 12),
                    CategoryCard(
                      icon: Icons.local_offer,
                      label: 'Sleepwear',
                      color: Colors.amber,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Top Selling',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.to(() => const AllProductsScreen());
                    },
                    child: const Text('See All'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const ProductGrid(itemCount: 6),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavigation(),
    );
  }

  Widget _buildLoadingScreen() {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}


class _ScannerScreen extends StatefulWidget {
  @override
  State<_ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<_ScannerScreen> {
  MobileScannerController cameraController = MobileScannerController();
  bool _isFlashOn = false;
  bool _isFrontCamera = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barcode Scanner'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            cameraController.dispose();
            Get.back();
          },
        ),
        actions: [

          IconButton(
            icon: Icon(
              _isFlashOn ? Icons.flash_on : Icons.flash_off,
              color: _isFlashOn ? Colors.yellow : Colors.grey,
            ),
            onPressed: _toggleFlash,
          ),

          IconButton(
            icon: Icon(
              _isFrontCamera ? Icons.camera_front : Icons.camera_rear,
            ),
            onPressed: _switchCamera,
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: cameraController,
            onDetect: (capture) {
              final barcodes = capture.barcodes;
              if (barcodes.isNotEmpty && barcodes.first.rawValue != null) {
                final String barcodeData = barcodes.first.rawValue!;
                // Delay slightly to ensure smooth transition
                Future.delayed(const Duration(milliseconds: 500), () {
                  cameraController.dispose();
                  Get.back();
                  // Process barcode through Get.find to access the parent class method
                  Get.find<HomeScreenController>().processBarcode(barcodeData);
                });
              }
            },
          ),

          CustomScannerOverlay(),
        ],
      ),
    );
  }

  void _toggleFlash() {
    setState(() {
      _isFlashOn = !_isFlashOn;
    });
    cameraController.toggleTorch();
  }

  void _switchCamera() {
    setState(() {
      _isFrontCamera = !_isFrontCamera;
    });
    cameraController.switchCamera();
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}

// Custom Scanner Overlay
class CustomScannerOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 250,
        height: 250,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.blue,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            // Corner borders
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.blue, width: 5),
                    left: BorderSide(color: Colors.blue, width: 5),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.blue, width: 5),
                    right: BorderSide(color: Colors.blue, width: 5),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.blue, width: 5),
                    left: BorderSide(color: Colors.blue, width: 5),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.blue, width: 5),
                    right: BorderSide(color: Colors.blue, width: 5),
                  ),
                ),
              ),
            ),
            // Instruction text
            Positioned(
              bottom: -40,
              left: 0,
              right: 0,
              child: Text(
                'Align barcode within the frame',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Helper Controller for barcode processing
class HomeScreenController extends GetxController {
  void processBarcode(String barcodeData) {
    // Implement your barcode processing logic here
    Get.dialog(
      AlertDialog(
        title: const Text('Scan Result'),
        content: Text('Scanned Data: $barcodeData'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}