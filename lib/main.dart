import 'package:flutter/material.dart';

import 'cv_page.dart';

void main() => runApp(const CvApp());

class CvApp extends StatelessWidget {
  const CvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Oeb Mengly — CV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF26333F)),
        useMaterial3: true,
        scaffoldBackgroundColor: kPageBg,
      ),
      home: const CvPage(),
    );
  }
}
