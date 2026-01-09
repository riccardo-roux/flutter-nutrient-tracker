import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_nutrient_tracker/food/foods/chicken.dart';
import 'package:flutter_nutrient_tracker/screens/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nutrient tracking app',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
