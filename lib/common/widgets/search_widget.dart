import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {

  final Function(String) onChanged;

  const SearchWidget({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),

      child: TextField(

        onChanged: onChanged,

        decoration: InputDecoration(

          hintText: 'Search contacts...',

          prefixIcon: const Icon(
            Icons.search,
          ),

          filled: true,

          fillColor: Colors.white,

          border: OutlineInputBorder(

            borderRadius: BorderRadius.circular(18),

            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}