import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:labs_memory/labs/lap9/screen/formscreen.dart';

Future<void> _unusedMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        body: TabBarView(children: [FormScreen()]), //HomeScreen(),
        bottomNavigationBar: TabBar(
          tabs: [
            Tab(text: "บันทึกอุณหภูมิ"),
            Tab(text: "รายชื่อนักเรียน"),
          ],
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
        ),
      ),
    );
  }
}
