import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intransit/app/modules/home/controllers/home_controller.dart';
import '../controllers/bottom_navigation_bar_controller.dart';

// 👇 Import your screens here
import '../../home/views/home_view.dart';
import '../../chat/views/chat_view.dart';
import '../../profile/views/profile_view.dart';

class BottomNavigationBarView extends GetView<BottomNavigationBarController> {
  const BottomNavigationBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      backgroundColor: Colors.black,
      body: IndexedStack(
        index: controller.currentIndex.value,
        children:  [
          HomeView(),     // 👈 your real view
          ChatView(),     // 👈 your real view
          ProfileView(),  // 👈 your real view
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: controller.currentIndex.value,
        onTap: controller.changeTab,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: "Chat",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    ));
  }
}
