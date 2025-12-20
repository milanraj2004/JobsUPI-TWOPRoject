import 'package:get/get.dart';
import '../../home/controllers/home_controller.dart';
import '../../profile/controllers/profile_controller.dart';
import '../../chat/controllers/chat_controller.dart';

class BottomNavigationBarController extends GetxController {
  var currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => ChatController());
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
