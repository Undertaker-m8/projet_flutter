
import 'package:flutter/material.dart';
import '../widgets/textfield.dart';
import '../widgets/button.dart';
import '../theme/colors.dart';

class ConnexionScreen extends StatefulWidget {
  const ConnexionScreen({super.key});

  @override
  State<ConnexionScreen> createState() => _ConnexionScreenState();
}

class _ConnexionScreenState extends State<ConnexionScreen> {

  //champs
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mdpController = TextEditingController();

  //contrôle format champs
  final RegExp formatEmail = RegExp(r'^[\w\.\-]+@[\w\-]+\.[a-zA-Z]{2,}$');
  bool isEmail(String value) => formatEmail.hasMatch(value);

  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    mdpController.dispose();
    super.dispose();
  }

  // Normalise le type pour éviter les bugs (Commerçant/Commercant, casse, espaces...)
  String _normalizeType(String? t) {
    if (t == null) return '';
    final s = t.trim().toLowerCase();
    return s
        .replaceAll('ç', 'c')
        .replaceAll('é', 'e')
        .replaceAll('è', 'e')
        .replaceAll('ê', 'e')
        .replaceAll('à', 'a')
        .replaceAll('ù', 'u');
  }

  Future<void> handleLogin() async {
    if (isLoading) return;

    final mail = emailController.text.trim();
    final motDePasse = mdpController.text;

    if (mail.isEmpty || motDePasse.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs.")),
      );
      return;
    }

    setState(() => isLoading = true);
      }

      
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text(
                    'Connexion',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 24),

                  CustomTextField(
                    controller: emailController,
                    label: 'MAIL',
                  ),
                  const SizedBox(height: 16),

                  CustomTextField(
                    controller: mdpController,
                    label: 'MOT DE PASSE',
                    obscure: true,
                  ),
                  const SizedBox(height: 24),

                  ButtonAcc(
                    label: isLoading ? "Connexion..." : "Se connecter",
                    onPressed: handleLogin,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}