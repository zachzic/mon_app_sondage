import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:animate_do/animate_do.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  void _register() async {
    // La logique de _register ne change pas, elle est déjà bien.
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty || _emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    setState(() { _isLoading = true; });

    try {
      final response = await http.post(
        Uri.parse('https://dummyjson.com/users/add'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'username': _usernameController.text,
          'password': _passwordController.text,
          'email': _emailController.text,
        }),
      );
      if (mounted) {
        if (response.statusCode == 200 || response.statusCode == 201) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Inscription réussie !')));
          Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erreur: ${response.statusCode}')));
        }
      }
    } catch (e) {
      if(mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Une erreur est survenue.')));
    } finally {
      if(mounted) setState(() { _isLoading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    // On enlève l'AppBar pour une apparence moderne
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
                // Titre et icône avec animation
                FadeInDown(
                  delay: Duration(milliseconds: 500),
                  child: Icon(Icons.person_add_alt_1, color: Colors.blue, size: 80),
                ),
                SizedBox(height: 15),
                FadeInDown(
                  delay: Duration(milliseconds: 600),
                  child: Text(
                    "Créez votre compte",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 40),

                // Champs de texte avec animations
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
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                FadeInLeft(
                  delay: Duration(milliseconds: 1000),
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

                // Bouton avec animation
                FadeInUp(
                  delay: Duration(milliseconds: 1100),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _register,
                      child: _isLoading
                          ? Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                      )
                          : Text('S\'inscrire'),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Bouton pour retourner en arrière
                FadeInUp(
                  delay: Duration(milliseconds: 1200),
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("J'ai déjà un compte"),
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