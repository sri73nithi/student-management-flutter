import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:student_management/core/app_theme.dart';
import 'package:student_management/providers/student_provider.dart';
import 'package:student_management/screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => StudentProvider())],
      child: const StudentManagementApp(),
    ),
  );
}

class StudentManagementApp extends StatelessWidget {
  const StudentManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Management',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
