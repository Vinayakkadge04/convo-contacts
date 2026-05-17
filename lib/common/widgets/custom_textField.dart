import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {

  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;
  final int? maxLines;
  final String? Function(String?)? validator;
  final TextCapitalization? textCapitalization;
  const CustomTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.keyboardType,
    this.maxLines,
    this.validator,
    this.textCapitalization
  });

  @override
  Widget build(BuildContext context) {

    return TextFormField(
      textCapitalization: textCapitalization ?? TextCapitalization.none,
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines ?? 1,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,

      ),
    );
  }
}