import 'package:flutter/material.dart';
import '../widgets/textfield.dart';
import '../widgets/button.dart';
import '../theme/colors.dart';

class InscriptionScreen extends StatefulWidget {
  const InscriptionScreen({super.key});

  @override
  State<InscriptionScreen> createState() =>
      _InscriptionParticulierScreenState();
}

class _InscriptionParticulierScreenState
    extends State<InscriptionScreen> {
  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController telephoneController = TextEditingController();
  final TextEditingController identiteController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController confirmMailController = TextEditingController();
  final TextEditingController mdpController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  int indexActif = 0;
  bool isLoading = false;

  final RegExp snPhoneRegex = RegExp(r'^\+221\d{9}$');
  final RegExp passportRegex = RegExp(r'^[A-Z]\d{7}$');

  @override
  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    telephoneController.dispose();
    identiteController.dispose();
    emailController.dispose();
    confirmMailController.dispose();
    mdpController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> handleSignup() async {
    if (isLoading) return;

    final nom = nomController.text.trim();
    final prenom = prenomController.text.trim();

    final telephoneRaw = telephoneController.text.trim();
    final telephone = telephoneRaw.replaceAll(RegExp(r'[\s-]'), '');

    final mail = emailController.text.trim();
    final confirmerMail = confirmMailController.text.trim();
    final motDePasse = mdpController.text;
    final confirmerMotDePasse = confirmPasswordController.text;

    if (nom.isEmpty ||
        prenom.isEmpty ||
        telephone.isEmpty ||
        mail.isEmpty ||
        confirmerMail.isEmpty ||
        motDePasse.isEmpty ||
        confirmerMotDePasse.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs.")),
      );
      return;
    }

    if (mail != confirmerMail) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Les adresses mail ne correspondent pas.")),
      );
      return;
    }

    if (motDePasse != confirmerMotDePasse) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Les mots de passe ne correspondent pas.")),
      );
      return;
    }

    setState(() => isLoading = true);
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 32),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [],
                  ),
                ),

                const SizedBox(height: 50),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Inscription',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: textColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                CustomTextField(label: 'NOM', controller: nomController),
                CustomTextField(label: 'PRENOM', controller: prenomController),
                CustomTextField(
                  label: 'NUMERO DE TELEPHONE',
                  controller: telephoneController,
                ),
                CustomTextField(label: 'MAIL', controller: emailController),
                CustomTextField(
                  label: 'CONFIRMER LE MAIL',
                  controller: confirmMailController,
                ),
                CustomTextField(
                  label: 'MOT DE PASSE',
                  controller: mdpController,
                  obscure: true,
                ),
                CustomTextField(
                  label: 'CONFIRMER LE MOT DE PASSE',
                  controller: confirmPasswordController,
                  obscure: true,
                ),

                const SizedBox(height: 32),

                ButtonAcc(
                  label: isLoading ? "Envoi..." : "Demande d'inscription",
                  onPressed: handleSignup,
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
