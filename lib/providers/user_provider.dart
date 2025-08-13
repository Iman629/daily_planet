import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase_service.dart';
import '../models/article_model.dart';

class UserProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseService _fs = FirebaseService();

  User? user;
  List<Map<String, dynamic>> bookmarks = [];
  StreamSubscription? _bookmarkSub;

  UserProvider() {
    _auth.authStateChanges().listen((u) {
      user = u;
      _bookmarkSub?.cancel();
      if (u != null) {
        _bookmarkSub = _fs.bookmarksStream(u.uid).listen((list) {
          bookmarks = list;
          notifyListeners();
        });
      } else {
        bookmarks = [];
        notifyListeners();
      }
      notifyListeners();
    });
  }

  Future<void> addBookmark(Article a) => _fs.addBookmark(a);
  Future<void> removeBookmark(String docId) =>
      _fs.removeBookmark(user!.uid, docId);

  @override
  void dispose() {
    _bookmarkSub?.cancel();
    super.dispose();
  }
}
