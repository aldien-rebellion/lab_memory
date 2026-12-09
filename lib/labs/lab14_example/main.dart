import 'package:flutter/material.dart';
import 'package:labs_memory/labs/lab14_example/screen/home.dart';

void _unusedMain() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Connect to API',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Connect to API')),
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      body: HomeScreen(),
    );
  }
}
