import 'package:flutter/material.dart';

class ButtonAcc extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const ButtonAcc({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        //gestion largeur et hauteur des boutons
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 34),
        minimumSize: const Size(double.infinity, 50), 
        //couleur texte bouton
        foregroundColor: Color.fromARGB(250, 28, 17, 4),
        side: const BorderSide(
          color: Color.fromARGB(250, 28, 17, 4),
          width: 2,
        ),
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        ),
        ),
      child: Text(label),
    );
  }
}



