import 'package:auth_demo/screens/register_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailTextController = TextEditingController();
  final passwordTextController = TextEditingController();

  void login() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      // Tenter de se connecter au compte avec l'email et le mot de passe
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailTextController.text,
        password: passwordTextController.text,
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Connexion ok')));
    } on FirebaseAuthException catch (e) {
      final msg = switch (e.code) {
        'user-disabled' => 'Compte est desactivé',
        'invalid-email' => 'Email invalide',
        'wrong-password' => 'Mot de passe invalide',
        'user-not-found' => 'Compte existe pas',
        _ => 'Erreur : ${e.code}',
      };

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Connexion'), backgroundColor: Colors.blue),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: emailTextController,
                decoration: InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              TextFormField(
                controller: passwordTextController,
                decoration: InputDecoration(labelText: 'Mot de passe'),
                obscureText: true,
              ),

              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Vous n'avez pas de compte ? ",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextSpan(
                      text: 'inscrivez-vous',
                      style: TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RegisterScreen(),
                            ),
                          );
                        },
                    ),
                  ],
                ),
              ),

              OutlinedButton.icon(
                onPressed: () {},
                label: Text('Se connecter avec Google'),
              ),

              ElevatedButton(onPressed: login, child: Text('Se connecter')),
            ],
          ),
        ),
      ),
    );
  }
}
