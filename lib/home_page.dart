import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:page_transition/page_transition.dart';
import 'package:animate_do/animate_do.dart';
import 'login_page.dart';
import 'polls_list_page.dart';

class HomePage extends StatelessWidget {
  final _storage = FlutterSecureStorage();

  void _logout(BuildContext context) async {
    await _storage.delete(key: 'token');
    // Utiliser une transition en fondu pour la déconnexion
    Navigator.pushAndRemoveUntil(
      context,
      PageTransition(type: PageTransitionType.fade, child: LoginPage()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Accueil'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => _logout(context),
          )
        ],
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FadeInDown(
              child: Icon(Icons.dashboard_rounded, size: 120, color: Colors.blue.withOpacity(0.7)),
            ),
            SizedBox(height: 20),
            FadeInUp(
              delay: Duration(milliseconds: 300),
              child: Text(
                'Ravi de vous revoir !',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            FadeInUp(
              delay: Duration(milliseconds: 400),
              child: Text(
                'Prêt à donner votre avis ?',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
              ),
            ),
            SizedBox(height: 50),
            FadeInUp(
              delay: Duration(milliseconds: 600),
              child: ElevatedButton.icon(
                icon: Icon(Icons.poll),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    PageTransition(type: PageTransitionType.rightToLeft, child: PollsListPage()),
                  );
                },
                label: Text('Voir les sondages'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}