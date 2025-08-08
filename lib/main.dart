import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'randevu_ekrani.dart';
import 'randevu_sonuc.dart';


void main() {
  runApp(const PetFindApp());
}

class PetFindApp extends StatelessWidget {
  const PetFindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PetFind',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const login_screen(),
    );
  }
}
