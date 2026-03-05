import 'package:flutter/material.dart';
import 'screens/foldersScreen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Recipebook App';
    return MaterialApp(
      title: appTitle,
      home: FoldersScreen(),
    );
  }
}
