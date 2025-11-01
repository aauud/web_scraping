/*
Nama        : Audelia Franetta
NIM         : 825230164
Mata Kuliah : Mobile Programming
Tugas Pert  : 11
================================
CATATAN: Project banyak reuse kode materi pertemuan 11 tentang menarik data dari URL
*/

import 'package:flutter/material.dart';
import '/ui/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  static const String _title = 'Flutter API Integration';
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _title,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}

