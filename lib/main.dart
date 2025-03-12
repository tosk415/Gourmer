import 'package:flutter/material.dart';
import 'package:gourmer/home_page.dart';
import 'package:gourmer/setting_page.dart';
import 'package:gourmer/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gourmer',
      theme: ThemeData(
        fontFamily: 'NotoSansJP',
      ),
      routes: <String, WidgetBuilder> {
        '/home': (BuildContext context) => const HomePage(),
        '/setting': (BuildContext context) => const SettingPage(),
        '/detail': (BuildContext context) => const DetailPage(),
      },
      home: const HomePage(),
    );
  }
}