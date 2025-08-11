import 'package:flutter/material.dart';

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

    // Comme l'API ne permet pas de stocker le vote, nous simulons l'action.
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Vote enregistré !'),
        content: Text("Merci d'avoir voté pour : $_selectedOption"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Ferme la pop-up
              Navigator.of(context).pop(); // Retourne à la liste des sondages
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<dynamic> options = widget.poll['tags'];

    return Scaffold(
      appBar: AppBar(
        title: Text('Répondre au sondage'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.poll['title'],
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              'Sélectionnez une option :',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            ...options.map((option) {
              return RadioListTile<String>(
                title: Text(option),
                value: option,
                groupValue: _selectedOption,
                onChanged: (value) {
                  setState(() {
                    _selectedOption = value;
                  });
                },
              );
            }).toList(),
            Spacer(), // Pousse le bouton vers le bas
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitVote,
                child: Text('Envoyer mon vote'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}