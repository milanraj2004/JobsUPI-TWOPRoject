import 'dart:ui';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';


class VerificationController extends GetxController {
  //TODO: Implement VerificationController

  String userEnterOtp = "";
  RxString otp = "".obs;
  String countryCode = "";
  String phoneNumber = "";
  String phoneOTP = "";
  final RxInt timerSeconds = 10.obs;
  Timer? countdownTimer;

  var pinController = TextEditingController();


  final defaultPinTheme = PinTheme(
    width: 46,
    height: 50,
    textStyle: TextStyle(fontSize: 20, color: Colors.white),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.white),
      borderRadius: BorderRadius.all(Radius.circular(10)),
      color: Colors.transparent,
    ),
  );
  void startTimer() {
    countdownTimer?.cancel(); // cancel existing
    timerSeconds.value = 30;
    countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timerSeconds.value > 0) {
        timerSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }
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
    countdownTimer?.cancel();
    super.onClose();
  }



}
