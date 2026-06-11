import 'package:flutter/material.dart';
import 'screens/product_list_screen.dart';

void main() {
  // TECHNICAL LOGIC: main() is the execution entry point for any Dart application.
  // runApp() takes the root widget and inflates it into the screen.
  runApp(const MyApp());
}

// SYNTAX: StatelessWidget means the widget's properties can't change after it's built.
// It relies entirely on the configuration passed to it or internal static values.
class MyApp extends StatelessWidget {
  // SYNTAX: constructor with super.key helps Flutter framework efficiently identify 
  // and manage widget updates in the element tree.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TECHNICAL LOGIC: MaterialApp is a pre-configured widget that provides routing, 
    // Material Design defaults, and the root overlay for navigation and dialogs.
    return MaterialApp(
      // BUSINESS LOGIC: We turn off the debug banner for a cleaner looking app in development.
      debugShowCheckedModeBanner: false,
      title: 'Gadgets Store',
      // TECHNICAL LOGIC: ThemeData configures the styling for the whole app.
      // useMaterial3 opts into the latest Google Material UI components.
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      // BUSINESS LOGIC: Landing screen for the app is the product catalog.
      home: const ProductListScreen(),
    );
  }
}