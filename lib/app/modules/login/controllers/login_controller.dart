import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  //TODO: Implement LoginController

  var countryCode = "+91".obs;
  var flagEmoji = "🇮🇳".obs;

  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  void setCountry(String code, String flag) {
    countryCode.value = code;
    flagEmoji.value = flag;
  }
  final List<String> jobSeekerList = [
    "Student",
    "Fresher",
    "Experienced",
    "Business Owner",

  ];
  final selectedJobSeeker = "Select Job Type".obs;


  @override
  void onInit() {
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


}
