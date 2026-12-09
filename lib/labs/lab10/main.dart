import 'package:flutter/material.dart';

import 'screen/home.dart'; // แก้ path ให้ตรงโปรเจคคุณ



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Register App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomeScreen(), // เปลี่ยนเป็นหน้าแรกของคุณ
    );
  }
}
