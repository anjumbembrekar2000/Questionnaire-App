import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSnackbar {

  static void show(String title, String message) {

    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black,
      colorText: Colors.white,
      margin: const EdgeInsets.all(10),
      borderRadius: 8,
      duration: const Duration(seconds: 2),
    );

  }

}