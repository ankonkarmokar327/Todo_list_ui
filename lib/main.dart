import 'package:flutter/material.dart';

import 'Screens_folder/tasklist_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Todo App',

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),

      home: const TaskListScreen(),
    );
  }
}