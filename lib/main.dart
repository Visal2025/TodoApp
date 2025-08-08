import 'package:flutter/material.dart';
import 'package:todoapp2/todo_Ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TodoUi(),
      debugShowCheckedModeBanner: false,
    );
  }
}