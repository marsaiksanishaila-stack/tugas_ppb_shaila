import 'package:flutter/material.dart';
import 'package:tugas_profil/tugas_listitem.dart';



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Applikasi Flutter",
      debugShowCheckedModeBanner: false,
      home:Tugas3Page()
    );
  }
}