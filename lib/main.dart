import 'package:flutter/material.dart';
import 'dashboard_page.dart';

void main() => runApp(const WaterTrackerApp());

class WaterTrackerApp extends StatelessWidget {
  const WaterTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF2F2F2),
        fontFamily: 'Sans-serif',
      ),
      home: const DashboardPage(),
    );
  }
}