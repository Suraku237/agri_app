import 'package:flutter/material.dart';
// Import your home page file here. 
// Replace 'your_project_name' with the actual name in your pubspec.yaml
import 'package:agri_app/home_page.dart'; 

void main() {
  runApp(const SmartGardenApp());
}

class SmartGardenApp extends StatelessWidget {
  const SmartGardenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Garden IoT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Using green color scheme to match your garden theme
        colorSchemeSeed: Colors.green,
      ),
      // This loads the DashboardScreen from your home_page.dart file
      home: const DashboardScreen(),
    );
  }
}