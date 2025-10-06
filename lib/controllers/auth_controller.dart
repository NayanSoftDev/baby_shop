import 'package:get/get.dart';

class AuthController extends GetxController {
  var isLoggedIn = false.obs;
  var currentUser = <String, String>{}.obs;
  var users = <Map<String, String>>[].obs;
  var pendingEmail = ''.obs; // Add this line

  @override
  void onInit() {
    super.onInit();
    // ডেমো ইউজার যোগ করুন
    users.add({
      'email': 'demo@example.com',
      'password': 'password123',
      'name': 'Demo User',
    });
  }

  bool signUp(String name, String email, String password) {
    if (users.any((user) => user['email'] == email)) {
      return false;
    }

    users.add({
      'email': email,
      'password': password,
      'name': name,
    });

    return true;
  }

  bool signIn(String email, String password) {
    final user = users.firstWhere(
          (user) => user['email'] == email && user['password'] == password,
      orElse: () => {},
    );

    if (user.isNotEmpty) {
      isLoggedIn.value = true;
      currentUser.value = user;
      return true;
    }

    return false;
  }

  void signOut() {
    isLoggedIn.value = false;
    currentUser.value = {};
  }

  bool isUserExists(String email) {
    return users.any((user) => user['email'] == email);
  }

  String getCurrentUserName() {
    return currentUser['name'] ?? 'Guest';
  }
}