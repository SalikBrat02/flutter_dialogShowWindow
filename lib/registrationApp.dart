import 'package:flutter/material.dart';
import 'package:flutter_dialogwindows_1/registrationPage.dart';

class RegistrationApp extends StatelessWidget {
  const RegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Регистрация',
      home: RegistrationPage(),
    );
  }
} 