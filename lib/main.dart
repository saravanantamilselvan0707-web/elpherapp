import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// Pointing to your exact subfolder directory paths
import 'package:mydemo_app/screens/home_screen.dart'; 
import 'package:mydemo_app/features/auth/screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const BookingApp());
}

class BookingApp extends StatelessWidget {
  const BookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Helpher',
      
      // 🟢 UPDATED: Global Theme configured for Option 3: Modern Dark Mode
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark, // Switches default components to a clean dark profile
        scaffoldBackgroundColor: const Color(0xFF121212), // Deep premium graphite canvas background
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E), // Slate dark top navigation header
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      
      home: const HomeScreen(), 
    );
  }
}
