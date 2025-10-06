import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/wishlist_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notificationsEnabled = true;
  bool darkModeEnabled = false;
  String selectedLanguage = 'English';


  void _logout() {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();


              Get.find<CartController>().clearCart();
              Get.find<WishlistController>().clearWishlist();


              Get.snackbar(
                'Logged Out',
                'You have been successfully logged out',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green,
                colorText: Colors.white,
                duration: const Duration(seconds: 2),
              );


              Future.delayed(const Duration(seconds: 2), () {

                _navigateToSignIn();
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }


  void _navigateToSignIn() {
    Get.offAllNamed('/signin');

  }

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    final WishlistController wishlistController = Get.find<WishlistController>();


    void editProfile() {
      Get.dialog(
        AlertDialog(
          title: const Text('Edit Profile'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    hintText: 'Enter your name',
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Enter your email',
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    hintText: 'Enter your phone number',
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Get.back();
                Get.snackbar(
                  'Success',
                  'Profile updated successfully!',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              },
              child: const Text('Save'),
            ),
          ],
        ),
      );
    }

    // Address Management
    void manageAddresses() {
      Get.to(() => Scaffold(
        appBar: AppBar(
          title: const Text('My Addresses'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildAddressCard(
              'Home Address',
              '123 Main Street, Zurich, Switzerland',
              true,
            ),
            const SizedBox(height: 16),
            _buildAddressCard(
              'Work Address',
              '456 Business District, Zurich, Switzerland',
              false,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Add New Address'),
              onPressed: () {
                Get.snackbar(
                  'Add Address',
                  'Add new address functionality would open here',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            ),
          ],
        ),
      ));
    }


    void managePayments() {
      Get.to(() => Scaffold(
        appBar: AppBar(
          title: const Text('Payment Methods'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildPaymentCard(
              'Visa •••• 1234',
              Icons.credit_card,
              Colors.blue,
              true,
            ),
            const SizedBox(height: 16),
            _buildPaymentCard(
              'MasterCard •••• 5678',
              Icons.credit_card,
              Colors.orange,
              false,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Add New Payment Method'),
              onPressed: () {
                Get.snackbar(
                  'Add Payment',
                  'Add new payment method functionality would open here',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
            ),
          ],
        ),
      ));
    }


    void viewOrderHistory() {
      Get.to(() => Scaffold(
        appBar: AppBar(
          title: const Text('Order History'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildOrderCard('ORD-12345', 'Delivered', '\$128.99'),
            const SizedBox(height: 16),
            _buildOrderCard('ORD-12346', 'Processing', '\$89.99'),
            const SizedBox(height: 16),
            _buildOrderCard('ORD-12347', 'Shipped', '\$45.99'),
          ],
        ),
      ));
    }


    void selectLanguage() {
      showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Select Language',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                RadioListTile(
                  title: const Text('English'),
                  value: 'English',
                  groupValue: selectedLanguage,
                  onChanged: (value) {
                    setState(() {
                      selectedLanguage = value.toString();
                    });
                    Get.back();
                    Get.snackbar(
                      'Language Changed',
                      'App language changed to English',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                RadioListTile(
                  title: const Text('German'),
                  value: 'German',
                  groupValue: selectedLanguage,
                  onChanged: (value) {
                    setState(() {
                      selectedLanguage = value.toString();
                    });
                    Get.back();
                    Get.snackbar(
                      'Sprache geändert',
                      'App-Sprache wurde auf Deutsch geändert',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                RadioListTile(
                  title: const Text('French'),
                  value: 'French',
                  groupValue: selectedLanguage,
                  onChanged: (value) {
                    setState(() {
                      selectedLanguage = value.toString();
                    });
                    Get.back();
                    Get.snackbar(
                      'Langue changée',
                      'Langue de l\'application changée en français',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
              ],
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: editProfile,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            _buildProfileHeader(),
            const SizedBox(height: 24),

            _buildStatisticsCards(cartController, wishlistController),
            const SizedBox(height: 24),


            _buildAccountSection(manageAddresses, managePayments, viewOrderHistory),
            const SizedBox(height: 24),


            _buildAppSettingsSection(selectLanguage),
            const SizedBox(height: 24),


            _buildSupportSection(),
            const SizedBox(height: 24),


            _buildLogoutSection(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Account Actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildLogoutTile(),
            ],
          ),
        ),
      ],
    );
  }


  Widget _buildLogoutTile() {
    return ListTile(
      leading: Icon(Icons.logout, color: Colors.red.shade600),
      title: Text(
        'Logout',
        style: TextStyle(
          color: Colors.red.shade600,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red.shade600),
      onTap: _logout,
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.greenAccent,
          child: ClipOval(
            child: Image.asset(
              'assets/images/cat.png',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'John Doe',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'john.doe@example.com',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, size: 16, color: Colors.grey),
            const SizedBox(width: 4),
            Text(
              'Zurich, Switzerland',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatisticsCards(CartController cartController, WishlistController wishlistController) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.shopping_cart,
            title: 'Cart Items',
            value: cartController.cartItems.length.toString(),
            color: Colors.blue,
            onTap: () => Get.toNamed('/cart'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.favorite,
            title: 'Wishlist',
            value: wishlistController.wishlistCount.toString(),
            color: Colors.red,
            onTap: () => Get.toNamed('/wishlist'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.star,
            title: 'Reviews',
            value: '12',
            color: Colors.amber,
            onTap: () {
              Get.snackbar(
                'Reviews',
                'Your product reviews would be shown here',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({required IconData icon, required String title, required String value, required Color color, required Function onTap}) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAccountSection(Function manageAddresses, Function managePayments, Function viewOrderHistory) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Account',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildListTile(
                icon: Icons.person,
                title: 'Personal Information',
                onTap: () {
                  Get.snackbar(
                    'Personal Info',
                    'Personal information screen would open here',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
              ),
              _buildListTile(
                icon: Icons.location_on,
                title: 'Addresses',
                onTap: () => manageAddresses(),
              ),
              _buildListTile(
                icon: Icons.payment,
                title: 'Payment Methods',
                onTap: () => managePayments(),
              ),
              _buildListTile(
                icon: Icons.shopping_bag,
                title: 'Order History',
                onTap: () => viewOrderHistory(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAppSettingsSection(Function selectLanguage) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'App Settings',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildListTile(
                icon: Icons.notifications,
                title: 'Notifications',
                trailing: Switch(
                  value: notificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      notificationsEnabled = value;
                    });
                    Get.snackbar(
                      'Notifications',
                      value ? 'Notifications enabled' : 'Notifications disabled',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
              ),
              _buildListTile(
                icon: Icons.language,
                title: 'Language',
                subtitle: selectedLanguage,
                onTap: () => selectLanguage(),
              ),
              _buildListTile(
                icon: Icons.dark_mode,
                title: 'Dark Mode',
                trailing: Switch(
                  value: darkModeEnabled,
                  onChanged: (value) {
                    setState(() {
                      darkModeEnabled = value;
                    });
                    Get.snackbar(
                      'Dark Mode',
                      value ? 'Dark mode enabled' : 'Dark mode disabled',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSupportSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Support',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          child: Column(
            children: [
              _buildListTile(
                icon: Icons.help,
                title: 'Help Center',
                onTap: () {
                  Get.to(() => Scaffold(
                    appBar: AppBar(title: const Text('Help Center')),
                    body: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Help center content would be shown here'),
                    ),
                  ));
                },
              ),
              _buildListTile(
                icon: Icons.support_agent,
                title: 'Contact Support',
                onTap: () {
                  Get.to(() => Scaffold(
                    appBar: AppBar(title: const Text('Contact Support')),
                    body: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          TextFormField(
                            decoration: const InputDecoration(labelText: 'Your Name'),
                          ),
                          TextFormField(
                            decoration: const InputDecoration(labelText: 'Email'),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          TextFormField(
                            decoration: const InputDecoration(labelText: 'Message'),
                            maxLines: 5,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              Get.back();
                              Get.snackbar(
                                'Message Sent',
                                'Your message has been sent to support',
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.green,
                                colorText: Colors.white,
                              );
                            },
                            child: const Text('Send Message'),
                          ),
                        ],
                      ),
                    ),
                  ));
                },
              ),
              _buildListTile(
                icon: Icons.description,
                title: 'Terms & Conditions',
                onTap: () {
                  Get.to(() => Scaffold(
                    appBar: AppBar(title: const Text('Terms & Conditions')),
                    body: const Padding(
                      padding: EdgeInsets.all(16),
                      child: SingleChildScrollView(
                        child: Text(
                          'Terms and conditions content would be shown here...',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ));
                },
              ),
              _buildListTile(
                icon: Icons.privacy_tip,
                title: 'Privacy Policy',
                onTap: () {
                  Get.to(() => Scaffold(
                    appBar: AppBar(title: const Text('Privacy Policy')),
                    body: const Padding(
                      padding: EdgeInsets.all(16),
                      child: SingleChildScrollView(
                        child: Text(
                          'Privacy policy content would be shown here...',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ));
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: trailing,
      onTap: onTap,
    );
  }

  Widget _buildAddressCard(String title, String address, bool isDefault) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (isDefault) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Default',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Text(address),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    Get.snackbar(
                      'Edit Address',
                      'Edit address functionality would open here',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  child: const Text('Edit'),
                ),
                TextButton(
                  onPressed: () {
                    Get.snackbar(
                      'Delete Address',
                      'Address deleted successfully',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  },
                  child: const Text('Delete', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentCard(String cardInfo, IconData icon, Color color, bool isDefault) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 12),
                Text(
                  cardInfo,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (isDefault) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Default',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    Get.snackbar(
                      'Edit Card',
                      'Edit card functionality would open here',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  child: const Text('Edit'),
                ),
                TextButton(
                  onPressed: () {
                    Get.snackbar(
                      'Remove Card',
                      'Card removed successfully',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: Colors.white,
                    );
                  },
                  child: const Text('Remove', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(String orderId, String status, String amount) {
    Color statusColor = status == 'Delivered' ? Colors.green :
    status == 'Shipped' ? Colors.blue : Colors.orange;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #$orderId',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  amount,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Get.to(() => Scaffold(
                      appBar: AppBar(title: Text('Order Details #$orderId')),
                      body: const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Order details would be shown here'),
                      ),
                    ));
                  },
                  child: const Text('View Details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}