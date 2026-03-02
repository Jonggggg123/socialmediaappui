import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'providers/user_provider.dart';
import 'providers/post_provider.dart';

import 'main_screen.dart';

void main() {
  // Ensure Flutter bindings are initialized for Gemini
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Gemini with your API Key
  Gemini.init(apiKey: 'YOUR_GEMINI_API_KEY_HERE');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => PostProvider()),
      ],
      child: const LinkedInApp(),
    ),
  );
}

class LinkedInApp extends StatelessWidget {
  const LinkedInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LinkedIn On',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1D2226),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1D2226),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF1D2226),
          margin: EdgeInsets.symmetric(vertical: 4),
        ),
        dividerTheme: const DividerThemeData(
          color: Colors.grey,
          thickness: 0.5,
        ),
      ),
      // Logic removed: App now opens directly to MainScreen
      home: const MainScreen(),
    );
  }
}