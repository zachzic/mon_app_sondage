import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'home_page.dart';
import 'login_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final _storage = FlutterSecureStorage();

  Future<String?> _getToken() async {
    return await _storage.read(key: 'token');
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'App de Sondage',
      // DÉFINITION DU THÈME GLOBAL
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue, // Couleur principale pour les boutons, appbar, etc.
        scaffoldBackgroundColor: Colors.grey[50], // Couleur de fond des pages
        inputDecorationTheme: InputDecorationTheme( // Style pour tous les TextField
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none, // Pas de bordure visible par défaut
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData( // Style pour tous les ElevatedButton
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            padding: EdgeInsets.symmetric(vertical: 16.0),
          ),
        ),
      ),
      home: FutureBuilder(
        future: _getToken(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator(); // Écran de chargement
          } else if (snapshot.hasData && snapshot.data != null) {
            return HomePage();
          } else {
            return LoginPage();
          }
        },
      ),
    );
  }
}