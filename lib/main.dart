import 'package:flutter/material.dart';
import 'presentation/database_selector/database_selector_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SelectorApp());
}

class SelectorApp extends StatelessWidget {
  const SelectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Database Selector',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const DatabaseSelectorPage(),
    );
  }
}