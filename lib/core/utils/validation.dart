import 'package:get/get_utils/src/get_utils/get_utils.dart';

class Validators {

  /// ---------------- NAME ----------------

  static String? validateName(String? value) {

    if (value == null || value.trim().isEmpty) {

      return 'Please enter full name';
    }

    if (value.trim().length < 2) {

      return 'Name is too short';
    }

    return null;
  }

  /// ---------------- PHONE ----------------

  static String? validatePhone(String? value) {

    if (value == null || value.trim().isEmpty) {

      return 'Please enter phone number';
    }

    if (value.trim().length < 10) {

      return 'Invalid phone number';
    }

    return null;
  }

  /// ---------------- EMAIL ----------------

  static String? validateEmail(String? value) {

    if (value == null || value.trim().isEmpty) {
      return null;
    }

    if (!GetUtils.isEmail(value.trim())) {

      return 'Invalid email address';
    }

    return null;
  }
}