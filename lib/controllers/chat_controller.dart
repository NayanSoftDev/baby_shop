import 'package:get/get.dart';
import '../models/chat_model.dart';

class ChatController extends GetxController {
  var messages = <ChatMessage>[].obs;
  var contacts = <ChatContact>[].obs;
  var isLoading = false.obs;
  var isTyping = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadChatContacts();
    loadSampleMessages();
  }

  void loadChatContacts() {
    contacts.assignAll([
      ChatContact(
        id: '1',
        name: 'Pet Shop Support',
        lastMessage: 'How can I help you with your order?',
        lastMessageTime: DateTime.now().subtract(const Duration(minutes: 5)),
        imageUrl: 'https://via.placeholder.com/40',
        unreadCount: 2,
      ),
      ChatContact(
        id: '2',
        name: 'Delivery Team',
        lastMessage: 'Your order is out for delivery',
        lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
        imageUrl: 'https://via.placeholder.com/40',
      ),
      ChatContact(
        id: '3',
        name: 'Veterinary Support',
        lastMessage: 'Pet health consultation available',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
        imageUrl: 'https://via.placeholder.com/40',
      ),
    ]);
  }

  void loadSampleMessages() {
    messages.assignAll([
      ChatMessage(
        id: '1',
        message: 'Hello! How can I help you today?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        isUser: false,
        imageUrl: 'https://via.placeholder.com/40',
      ),
      ChatMessage(
        id: '2',
        message: 'I have a question about my recent order',
        timestamp: DateTime.now().subtract(const Duration(minutes: 9)),
        isUser: true,
      ),
      ChatMessage(
        id: '3',
        message: 'Sure, I\'d be happy to help. What\'s your order number?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
        isUser: false,
        imageUrl: 'https://via.placeholder.com/40',
      ),
      ChatMessage(
        id: '4',
        message: 'It\'s #12345. When will it be delivered?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 7)),
        isUser: true,
      ),
      ChatMessage(
        id: '5',
        message: 'Your order is scheduled for delivery tomorrow between 2-4 PM.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        isUser: false,
        imageUrl: 'https://via.placeholder.com/40',
      ),
    ]);
  }

  void sendMessage(String message) {
    if (message.trim().isEmpty) return;

    // Add user message
    messages.add(ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      message: message,
      timestamp: DateTime.now(),
      isUser: true,
    ));

    // Simulate typing
    isTyping.value = true;

    // Simulate bot response after delay
    Future.delayed(const Duration(seconds: 1), () {
      isTyping.value = false;
      messages.add(ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        message: _generateResponse(message),
        timestamp: DateTime.now(),
        isUser: false,
        imageUrl: 'https://via.placeholder.com/40',
      ));
    });
  }

  String _generateResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();

    if (lowerMessage.contains('order') || lowerMessage.contains('delivery')) {
      return 'Your order #12345 is scheduled for delivery tomorrow. Would you like tracking information?';
    } else if (lowerMessage.contains('product') || lowerMessage.contains('item')) {
      return 'We have a wide range of pet products. Are you looking for something specific?';
    } else if (lowerMessage.contains('return') || lowerMessage.contains('exchange')) {
      return 'We have a 30-day return policy. Please provide your order number for assistance.';
    } else if (lowerMessage.contains('thank')) {
      return 'You\'re welcome! Is there anything else I can help you with?';
    } else {
      return 'Thank you for your message. How can I assist you today?';
    }
  }

  void clearChat() {
    messages.clear();
  }

  void markAsRead(String contactId) {
    final index = contacts.indexWhere((contact) => contact.id == contactId);
    if (index != -1) {
      final contact = contacts[index];
      contacts[index] = ChatContact(
        id: contact.id,
        name: contact.name,
        lastMessage: contact.lastMessage,
        lastMessageTime: contact.lastMessageTime,
        imageUrl: contact.imageUrl,
        unreadCount: 0,
      );
    }
  }
}