import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {

  final String text;

  final VoidCallback onTap;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      width: double.infinity,

      height: 56,

      child: ElevatedButton(

        onPressed: onTap,

        style: ElevatedButton.styleFrom(

          elevation: 0,

          shape: RoundedRectangleBorder(

            borderRadius: BorderRadius.circular(18),
          ),
        ),

        child: Text(

          text,

          style: const TextStyle(

            fontSize: 16,

            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}