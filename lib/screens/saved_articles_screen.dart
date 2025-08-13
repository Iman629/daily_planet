import 'package:daily_planet/models/article_model.dart';
import 'package:daily_planet/screens/article_details_screen.dart';
import 'package:daily_planet/services/firebase_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SavedArticlesScreen extends StatelessWidget {
  const SavedArticlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser!;
    return Scaffold(
      appBar: AppBar(title: const Text('My Saved Articles')),
      body: StreamBuilder<List<Article>>(
        stream: FirebaseService.getSavedArticles(user.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No saved articles found.'));
          } else {
            final savedArticles = snapshot.data!;
            return ListView.builder(
              itemCount: savedArticles.length,
              itemBuilder: (context, index) {
                final article = savedArticles[index];
                return ListTile(
                  leading: Image.network(
                    article.urlToImage,
                    width: 100,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Image.asset('assets/placeholder.png'),
                  ),
                  title: Text(article.title),
                  subtitle: Text(article.description),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ArticleDetailsScreen(article: article),
                      ),
                    );
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      await FirebaseService.deleteArticle(
                        user.uid,
                        article.title,
                      );
                      // ignore: use_build_context_synchronously
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Deleted saved article')),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
