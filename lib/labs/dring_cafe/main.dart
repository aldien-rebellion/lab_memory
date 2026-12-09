import 'package:flutter/material.dart';
import 'MoneyBox.dart';

void _unusedMain() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'account ',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'myaccount artchariya keawhan'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

/*
class _MyHomePageState extends State<MyHomePage> {
 
  List<cafemenu> menu = [
    cafemenu('herbicide', 50, 'assets/dring_cafe/menu1.jpg'),
    cafemenu('bleach', 60, 'assets/dring_cafe/menu2.jpg'),
    cafemenu('chlorine', 65, 'assets/dring_cafe/menu3.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('account พงศกร กุดพรมมา'),
      ),
      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (BuildContext context, int index) {
          cafemenu drink = menu[index];
          return ListTile(
            leading: Image.asset(drink.img),
            title: Text(drink.name, style: TextStyle(fontSize: 30)),
            subtitle: Text(
              'ราคา' + drink.price.toString() + 'บาท',
              style: TextStyle(fontSize: 24),
            ),
          );
        },
      ),
    );
  }
}*/
class _MyHomePageState extends State<MyHomePage> {
  double income = 15000; // รายรับ
  double expense = 5000; // รายจ่าย
  double balance = 10000; // คงเหลือ

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        title: Text(widget.title, style: const TextStyle(fontSize: 26)),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            MoneyBox(
              title: "ยอดเงินคงเหลือ",
              amount: balance,
              color: Colors.blue,
              height: 120,
            ),
            MoneyBox(
              title: "รายรับ",
              amount: income,
              color: Colors.green,
              height: 120,
            ),
            MoneyBox(
              title: "รายจ่าย",
              amount: expense,
              color: Colors.red,
              height: 120,
            ),
          ],
        ),
      ),
    );
  }
}
