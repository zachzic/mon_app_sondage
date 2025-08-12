import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'poll_detail_page.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:page_transition/page_transition.dart';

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
          // WRAPPER POUR L'ANIMATION DE LISTE
          return AnimationLimiter(
            child: ListView.builder(
              itemCount: polls.length,
              itemBuilder: (context, index) {
                final poll = polls[index];
                if (poll['tags'] == null || poll['tags'].length < 2) {
                  return SizedBox.shrink();
                }
                // CHAQUE ÉLÉMENT EST ENVELOPPÉ DANS UN WIDGET D'ANIMATION
                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 375),
                  child: SlideAnimation( // Animation de glissement
                    verticalOffset: 50.0,
                    child: FadeInAnimation( // Animation de fondu
                      child: Card(
                        margin: EdgeInsets.symmetric(
                            horizontal: 15, vertical: 8),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        child: ListTile(
                          leading: Icon(
                              Icons.poll_outlined, color: Colors.blue[400]),
                          title: Text(poll['title']),
                          trailing: Icon(Icons.chevron_right),
                          onTap: () {
                            Navigator.push(context, PageTransition(
                              type: PageTransitionType.rightToLeft,
                              child: PollDetailPage(poll: poll),
                            ));
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}