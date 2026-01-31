import 'package:flutter/material.dart';
import '../theme/colors.dart'; 

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscure;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
          ),
        ),

        TextField(
          controller: controller,
          obscureText: obscure,
          style: const TextStyle(
            color: textColor, // <-- couleur du texte dans le champ
          ),
          decoration: const InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Color.fromARGB(250, 28, 17, 4)),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: textColor, width: 2),
            ),
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}

