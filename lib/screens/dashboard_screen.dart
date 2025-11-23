import 'package:flutter/material.dart';
import '../models/article.dart';
import '../widgets/article_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Data dummy articles
    final List<Article> articles = [
      Article(
        title: 'How to Create a Life You Love',
        subtitle: 'No magical thinking required',
        author: 'Personal Growth',
        authorImage: 'assets/images/profile.jpg', 
        date: 'Jul 28',
        claps: 15800,
        comments: 626,
        thumbnail: 'assets/images/landscape1.jpg',
      ),
      Article(
        title: 'Why. It\'s. So. Hard. To. Focus.',
        subtitle: 'And what to do about annoying distractions',
        author: 'Wise & Well',
        authorImage: 'assets/images/profile.jpg', 
        date: 'Jun 30',
        claps: 2700,
        comments: 85,
        thumbnail: 'assets/images/squirrel.jpg', 
        verified: true,
      ),
      Article(
        title: 'iPhone Apps That\'ll Make You Wonder',
        subtitle: 'Smart apps combine AI and creativity',
        author: 'Tsumit',
        authorImage: 'assets/images/profile.jpg', 
        date: 'Aug 12',
        claps: 112,
        comments: 3,
        thumbnail: 'assets/images/phones.jpg', 
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Header with tabs
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  const Text(
                    'For you',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 32),
                  Text(
                    'Featured',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            // Articles list
            Expanded(
              child: ListView.builder(
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  return ArticleCard(article: articles[index]);
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.green,
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }
}