import 'package:emcommercelite/feature/login/presentation/loginPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ecommerce Lite',
      debugShowCheckedModeBanner: false,
      home: Scaffold(appBar: AppBar(), body: Loginpage()),
    );
  }
}
