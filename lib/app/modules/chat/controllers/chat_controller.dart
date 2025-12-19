import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ChatController extends GetxController {
  RxList<Map<String, dynamic>> messages = <Map<String, dynamic>>[].obs;
  TextEditingController chatInput = TextEditingController();

  void sendMessage() {
    if (chatInput.text.trim().isEmpty) return;

    messages.add({
      'text': chatInput.text.trim(),
      'isUser': true,
    });

    // Dummy NSDC Response after 1 sec
    Future.delayed(const Duration(seconds: 1), () {
      messages.add({
        'text': "We received: ${chatInput.text.trim()}",
        'isUser': false,
      });
    });

    chatInput.clear();
  }
}
