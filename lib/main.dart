import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'signup_page.dart'; // Import your SignupPage class
import 'login_page.dart'; // Import your LoginPage class
import 'dashboard_page.dart'; // Import your DashboardPage class

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Soft Skills App',
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(), // Set the initial route to LoginPage
        '/signup': (context) => SignupPage(),
        '/dashboard': (context) => DashboardPage(),
      },
    );
  }
}

// Define your LoginPage, SignupPage, and DashboardPage classes here or import them.