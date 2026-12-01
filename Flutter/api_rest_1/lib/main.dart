import 'package:api_rest_1/screen/posts_screen.dart';
import 'package:api_rest_1/screen/users_screen.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: UsersScreen(),
    );
  }
}
