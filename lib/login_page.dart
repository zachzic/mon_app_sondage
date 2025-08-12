import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:page_transition/page_transition.dart';
import 'home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _storage = FlutterSecureStorage();

  // DÉCLARATION DE LA VARIABLE MANQUANTE // <-- AJOUTÉ
  bool _isLoading = false;

  void _login() async {
    // Empêcher les clics multiples pendant le chargement
    if (_isLoading) return;

    // Active l'état de chargement et reconstruit l'interface // <-- AJOUTÉ
    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('https://dummyjson.com/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'username': _usernameController.text,
          'password': _passwordController.text,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        await _storage.write(key: 'token', value: data['token']);

        if (mounted) { // Vérifie si le widget est toujours dans l'arbre
          Navigator.pushReplacement(context, PageTransition(
            type: PageTransitionType.fade,
            child: HomePage(),
          ));
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Échec de la connexion. Vérifiez vos identifiants.')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Une erreur est survenue: $e')),
        );
      }
    } finally {
      // Désactive l'état de chargement à la fin de la requête // <-- AJOUTÉ
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(30.0),
            width: double.infinity,
            height: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeInDown(
                  delay: Duration(milliseconds: 500),
                  child: Icon(Icons.poll, color: Colors.blue, size: 100),
                ),
                SizedBox(height: 20),
                FadeInDown(
                  delay: Duration(milliseconds: 600),
                  child: Text(
                    "Bienvenue !",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 40),

                FadeInLeft(
                  delay: Duration(milliseconds: 800),
                  child: TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'Nom d\'utilisateur',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                FadeInLeft(
                  delay: Duration(milliseconds: 900),
                  child: TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Mot de passe',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                ),
                SizedBox(height: 40),

                FadeInUp(
                  delay: Duration(milliseconds: 1000),
                  child: SizedBox(
                    width: double.infinity,
                    // Utilisation de la variable _isLoading pour modifier le bouton // <-- MODIFIÉ
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _login,
                      child: _isLoading
                          ? Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                      )
                          : Text('Se connecter'),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                FadeInUp(
                  delay: Duration(milliseconds: 1100),
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(context, PageTransition(
                          type: PageTransitionType.rightToLeftWithFade,
                          child: RegisterPage()
                      ));
                    },
                    child: Text("Pas encore de compte ? S'inscrire"),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}