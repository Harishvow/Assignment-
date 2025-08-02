import 'package:flutter/material.dart';
import 'package:my_app/pages/role.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Role(),
      debugShowCheckedModeBanner: false,
    );
  }
}

