import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:daily_planet/models/article_model.dart';

class FirebaseService {
  static final _firestore = FirebaseFirestore.instance;

  static Future<void> saveArticle(String userId, Article article) async {
    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('saved_articles')
        .doc(article.title); // Using title as ID - consider a better unique ID

    await docRef.set({
      'title': article.title,
      'url': article.url,
      'description': article.description,
      'urlToImage': article.urlToImage,
      'publishedAt': article.publishedAt,
      'addedAt': FieldValue.serverTimestamp(),
    });
  }

  static Stream<List<Article>> getSavedArticles(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('saved_articles')
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            return Article(
              title: data['title'],
              description: data['description'],
              url: data['url'],
              urlToImage: data['urlToImage'],
              publishedAt: data['publishedAt'] ?? '',
            );
          }).toList(),
        );
  }

  static Future<void> deleteArticle(String userId, String title) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('saved_articles')
        .doc(title)
        .delete();
  }

  bookmarksStream(String uid) {}

  Future<void> addBookmark(Article a) async {}

  Future<void> removeBookmark(String uid, String docId) async {}
}
