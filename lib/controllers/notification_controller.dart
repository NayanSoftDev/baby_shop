import 'package:get/get.dart';
import '../models/notification_model.dart';

class NotificationController extends GetxController {
  var notifications = <NotificationModel>[].obs;
  var unreadCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  void loadNotifications() {
    // Sample notifications
    notifications.assignAll([
      NotificationModel(
        id: '1',
        title: 'Order Shipped',
        message: 'Your order #12345 has been shipped!',
        date: DateTime.now().subtract(const Duration(minutes: 5)),
        type: 'order',
      ),
      NotificationModel(
        id: '2',
        title: 'Special Offer',
        message: 'Get 25% off on all pet food!',
        date: DateTime.now().subtract(const Duration(hours: 2)),
        type: 'promotion',
      ),
      NotificationModel(
        id: '3',
        title: 'Welcome to Pet Shop!',
        message: 'Thanks for installing our app. Enjoy shopping!',
        date: DateTime.now().subtract(const Duration(days: 1)),
        type: 'system',
        isRead: true,
      ),
    ]);

    updateUnreadCount();
  }

  void markAsRead(String id) {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      notifications[index] = NotificationModel(
        id: notifications[index].id,
        title: notifications[index].title,
        message: notifications[index].message,
        date: notifications[index].date,
        isRead: true,
        type: notifications[index].type,
      );
      updateUnreadCount();
    }
  }

  void updateUnreadCount() {
    unreadCount.value = notifications.where((n) => !n.isRead).length;
  }
}