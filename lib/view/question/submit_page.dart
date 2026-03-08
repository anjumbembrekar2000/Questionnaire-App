import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:questionnaire_app/helper/app_routes.dart';

import '../../helper/app_colors.dart';

class SubmitPage extends StatelessWidget {
  const SubmitPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientTwo, AppColors.gradientOne],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Check Icon
              Image.asset(
                "assets/check-mark.png",
                height: 120,
                width: 120,
              ),

              const SizedBox(height: 20),

              const Text(
                "Response Submitted Successfully",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),


              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                onPressed: () {

                  Get.offAllNamed(AppRoutes.home);
                },
                child:  Text("OK",style: TextStyle(color: AppColors.white),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}