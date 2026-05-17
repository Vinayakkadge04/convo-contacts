import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppSnackbar {

  static void success({
    required String message,
  }) {

    Get.snackbar(

      'Success',

      message,

      backgroundColor: Colors.green,

      colorText: Colors.white,

      snackPosition: SnackPosition.BOTTOM,

      margin: const EdgeInsets.all(16),
    );
  }

  static void error({
    required String message,
  }) {

    Get.snackbar(

      'Error',

      message,

      backgroundColor: Colors.red,

      colorText: Colors.white,

      snackPosition: SnackPosition.BOTTOM,

      margin: const EdgeInsets.all(16),
    );
  }
}