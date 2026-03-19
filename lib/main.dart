import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'page1.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialisation de Firebase
  // Note: Vous devrez configurer votre projet sur la console Firebase 
  // et ajouter le fichier google-services.json (Android) / GoogleService-Info.plist (iOS)
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Erreur Firebase: $e");
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SanteFocus',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const LandingPage(),
    );
  }
}
