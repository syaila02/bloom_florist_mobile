import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // Import file yang baru dibuat

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bloom Florist',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: LoginScreen(), // Set halaman utama ke Login
    );
  }
}
