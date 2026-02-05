import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String name;
  final String sureName;
  final String phone;
  final String email;
  final String login;

  const ResultPage ({super.key,
  required this.name,
  required this.email,
  required this.login,
  required this.phone,
  required this.sureName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Данные пользователя'),
      ),
      body: Padding(padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Имя: $name'),
          Text('Фамилия: $sureName'),
          Text('Телефон: $phone'),
          Text('Email: $email'),
          Text('Логин: $login'),
        ],
      ),),
    );
  }
}