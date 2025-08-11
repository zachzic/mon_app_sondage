import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'poll_detail_page.dart';

class PollsListPage extends StatefulWidget {
  @override
  _PollsListPageState createState() => _PollsListPageState();
}

class _PollsListPageState extends State<PollsListPage> {
  Future<List<dynamic>>? _pollsFuture;

  @override
  void initState() {
    super.initState();
    _pollsFuture = fetchPolls();
  }

  Future<List<dynamic>> fetchPolls() async {
    final response = await http.get(Uri.parse('https://dummyjson.com/posts'));
    if (response.statusCode == 200) {
      // La liste des sondages se trouve dans la clé 'posts'
      return json.decode(response.body)['posts'];
    } else {
      throw Exception('Failed to load polls');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sondages disponibles'),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _pollsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Aucun sondage trouvé.'));
          }

          final polls = snapshot.data!;
          return ListView.builder(
            itemCount: polls.length,
            itemBuilder: (context, index) {
              final poll = polls[index];
              // On s'assure que le sondage a au moins 2 options (tags)
              if (poll['tags'] == null || poll['tags'].length < 2) {
                return SizedBox.shrink(); // Ne rien afficher si pas d'options
              }
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(poll['title']),
                  trailing: Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PollDetailPage(poll: poll),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}