// main.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'activity_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'กิจกรรมนักศึกษา',
      theme: ThemeData(
        // เปลี่ยนจาก primarySwatch เป็น colorScheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 177, 216, 248), // เปลี่ยนสีตรงนี้ได้เลยตามที่คุณต้องการ
        ),
        textTheme: GoogleFonts.kanitTextTheme(),
        useMaterial3: true,
      ),
      home: const ActivityListScreen(),
    );
  }
}