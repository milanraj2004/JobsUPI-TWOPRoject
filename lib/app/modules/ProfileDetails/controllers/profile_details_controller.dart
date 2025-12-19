import 'package:get/get.dart';

class ProfileDetailsController extends GetxController {
  //TODO: Implement ProfileDetailsController
  RxString  nsdcName = "".obs;

  final count = 0.obs;
  @override
  void onInit() {
    nsdcName.value = Get.arguments["nsdcName"];

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}
