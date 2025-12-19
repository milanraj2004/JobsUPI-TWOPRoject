import 'package:get/get.dart';
import '../../profile/controllers/profile_controller.dart';

class BottomNavigationBarController extends GetxController {
  var currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    Get.lazyPut(() => ProfileController()); // ⭐️ FIX
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
