import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:labs_memory/labs/lap9_copy/screen/display.dart';
import 'screen/formscreen.dart';

void _unusedMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter 6634',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'pongsakorn6634'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: TabBarView(children: [FormScreen(), DisplayScreen()]),
        bottomNavigationBar: TabBar(
          tabs: [
            Tab(text: 'บันทึกอุณหภูมิ'),
            Tab(text: 'รายละเอียด'),
          ], // Tab
        ), // TabBar
        backgroundColor: Colors.blue,
      ),
    );
  }
}
