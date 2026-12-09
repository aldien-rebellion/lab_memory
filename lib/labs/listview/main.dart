import 'dart:convert';

import 'package:flutter/material.dart';

void _unusedMain() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ListView pongsakorn kutpromma',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'ListView pongsakorn kutpromma'),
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
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Container(
          child: ListView.builder(
            itemCount: 50,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                title: Text('เมนูที่ ${index + 1}'),
                subtitle: Text('หัวข้อย่อยที่ ${index + 1}'),
              );
            },
            // children: getData(10),
          ),
        ),
      ),
    );
  }
}
/*
//preparation
List<Widget> getData(int count){
  List<Widget> data = [];
  for (var i = 0; i < count; i++){
    data.add(Text('เมนูที่ ${i + 1}',style: TextStyle(fontSize: 25),));
  }
  return data;
}*/

List<Widget> getData(int count) {
  //data custor text wiget
  List<Widget> data = [];
  for (var i = 0; i < count; i++) {
    var menu = ListTile(
      title: Text('เมนูที่ ${i + 1}', style: TextStyle(fontSize: 25)),
      subtitle: Text('หัวข้อย่อยที่ ${i + 1}'),
    );
    data.add(menu);
  }
  return data;
}
