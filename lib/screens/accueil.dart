import 'package:demo/screens/connexion.dart';
import 'package:demo/screens/inscription.dart';
import 'package:flutter/material.dart';
import '../widgets/button.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const SizedBox(height: 40),

                // BOUTON CONNEXION
                ButtonAcc(
                  label: 'CONNEXION',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ConnexionScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 16),

                // BOUTON INSCRIPTION
                ButtonAcc(
                  label: 'INSCRIPTION',
                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const InscriptionScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}