import 'package:daily_planet/screens/home_screen.dart';
import 'package:daily_planet/screens/login_screen.dart';

// ignore: unused_import
import 'package:daily_planet/screens/register_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyA1GUq4MkiA2-poYx_8v6oT3idsxi1I8Kk",
      authDomain: "daily-planet-news-2b373.firebaseapp.com",
      projectId: "daily-planet-news-2b373",
      storageBucket: "daily-planet-news-2b373.firebasestorage.app",
      messagingSenderId: "493905575925",
      appId: "1:493905575925:web:b87e7261b7623f2f732abc",
      measurementId: "G-5PMTCMG9KM",
    ),
  );

  await dotenv.load(fileName: ".env");

  runApp(const DailyPlanetApp());
}

class DailyPlanetApp extends StatelessWidget {
  const DailyPlanetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamProvider<User?>.value(
      value: FirebaseAuth.instance.authStateChanges(),
      initialData: null,
      catchError: (_, __) => null,
      child: MaterialApp(
        title: 'Daily Planet News',
        theme: ThemeData(primarySwatch: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<User?>(context);

    if (user == null) {
      return const LoginScreen();
    } else {
      return const HomeScreen();
    }
  }
}
