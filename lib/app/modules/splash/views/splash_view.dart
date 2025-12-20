import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intransit/app_constants/color_constants.dart';
import 'package:intransit/app_constants/image_constants.dart';
import 'package:intransit/widgets/rounded_button.dart';
import '../../../routes/app_pages.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Match the background color
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Image
            // Image.asset(
            //   ImageConstants.imgLogo, // Replace with your actual image path
            //   width: 350,
            //   height: 150,
            // ),


            // Tagline
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Welcome  to JobsUPI - Your Gateway to Seamless Job Opportunities',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  color: Colors.white,
                    fontWeight: FontWeight.bold
                ),
              ),
            ),
            const SizedBox(height: 420),

            // Get Started Button
           Padding(
             padding: const EdgeInsets.all(16.0),
             child: AppButton("Get Started",
                     backgroundColor: kColorSecondary,
                     (){
               Get.toNamed(Routes.LOGIN);
             }),
           )
          ],
        ),
      ),
    );
  }
}
