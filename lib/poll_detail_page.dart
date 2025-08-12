import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class PollDetailPage extends StatefulWidget {
  final Map<String, dynamic> poll;
  PollDetailPage({required this.poll});

  @override
  _PollDetailPageState createState() => _PollDetailPageState();
}

class _PollDetailPageState extends State<PollDetailPage> {
  String? _selectedOption;

  void _submitVote() {
    if (_selectedOption == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Veuillez sélectionner une option.')),
      );
      return;
    }

    // Dialogue de confirmation stylisé
    showDialog(
      context: context,
      builder: (context) => ZoomIn( // Animation sur le dialogue
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          icon: Icon(Icons.check_circle_outline, color: Colors.green, size: 50),
          title: Text('Vote enregistré !', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text("Merci d'avoir voté pour :\n\"$_selectedOption\"", textAlign: TextAlign.center),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Ferme la pop-up
                Navigator.of(context).pop(); // Retourne à la liste des sondages
              },
              child: Text('Super !'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<dynamic> options = widget.poll['tags'];

    return Scaffold(
      appBar: AppBar(
        title: Text('Répondre au sondage'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Carte pour la question
            FadeInDown(
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    widget.poll['title'],
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),

            // Options avec animation
            ...List.generate(options.length, (index) {
              final option = options[index];
              return FadeInUp(
                delay: Duration(milliseconds: 200 * (index + 1)),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  // Carte pour chaque option de radio
                  child: Card(
                    elevation: _selectedOption == option ? 4 : 1,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: RadioListTile<String>(
                      title: Text(option),
                      value: option,
                      groupValue: _selectedOption,
                      onChanged: (value) {
                        setState(() { _selectedOption = value; });
                      },
                      activeColor: Colors.blue,
                      controlAffinity: ListTileControlAffinity.trailing,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              );
            }),
            SizedBox(height: 30),

            // Bouton final avec animation
            FadeInUp(
              delay: Duration(milliseconds: 200 * (options.length + 2)),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitVote,
                  child: Text('Envoyer mon vote'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}