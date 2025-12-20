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

    String userMsg = chatInput.text.trim(); // store now

    // Dummy NSDC Responses
    Future.delayed(const Duration(seconds: 1), () {
      messages.add({
        'text': "We received: $userMsg",
        'isUser': false,
      });
    });

    // Second dummy response
    Future.delayed(const Duration(seconds: 2), () {
      messages.add({
        'isUser': false,
        'text':
        "Thank you for messaging!\n"
            "We received your message.\n"
            "Our team will get back to you.\n"
            "Please apply for job role\n"
            "Noted. Anything else?",
      });
    });


    chatInput.clear();
  }
}
