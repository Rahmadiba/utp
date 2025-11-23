import 'package:flutter/material.dart';
import '../models/article.dart';
import '../widgets/article_card.dart';

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Article> followingArticles = [
      Article(
        title: 'The Imminent Solar Conjunction of 3I/ATLAS',
        subtitle: 'On October 21, 2025, the interstellar object 3I/ATLAS will be exactly on...',
        author: 'Avi Loeb',
        authorImage: 'assets/images/avi_loeb.jpg', 
        date: '1d ago',
        claps: 1000,
        comments: 70,
        thumbnail: 'assets/images/solar.jpg', 
      ),
      Article(
        title: 'A Sunward Jet from 3I/ATLAS, Imaged by the Two-meter Twin Telescope',
        subtitle: 'The most tantalizing feature of the interstellar object 3I/ATLAS, was di...',
        author: 'Avi Loeb',
        authorImage: 'assets/images/avi_loeb.jpg',
        date: '3d ago',
        claps: 2200,
        comments: 106,
        thumbnail: 'assets/images/jet.jpg', 
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Following',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  _buildTab('Writers', true),
                  const SizedBox(width: 12),
                  _buildTab('Publications', false),
                  const SizedBox(width: 12),
                  _buildTab('Writers and publications', false),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Author card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: const AssetImage('assets/images/avi_loeb.jpg'), 
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Avi Loeb',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Divider(color: Colors.grey, height: 1),
            // Articles from followed authors
            Expanded(
              child: ListView.builder(
                itemCount: followingArticles.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 16,
                              backgroundImage: AssetImage(followingArticles[index].authorImage),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              followingArticles[index].author,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                            const Spacer(),
                            const Text(
                              'Profile',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                      ArticleCard(article: followingArticles[index]),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.grey.shade900 : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.white : Colors.grey.shade700,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontSize: 14,
        ),
      ),
    );
  }
}