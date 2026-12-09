import 'package:flutter/material.dart';

void _unusedMain() {
  runApp(MyApp());
}

//stl --to create statelesswidget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'hello',
      home: MyHomePage(),
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.pink)),
    );
  }
}

//stf
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int number = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('widget1 พงศกร กุดพรมมา'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              'hello flutter',
              style: TextStyle(color: Colors.blue, fontSize: 30),
            ),
            Text(
              number.toString(),
              style: TextStyle(color: Colors.blue, fontSize: 30),
            ),

            Image.network(
              'data:image/jpeg;base64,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',
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  number--;
                });
              },
              child: Text("Action_Subtraction"),
            ),
            TextFormField(
              decoration: new InputDecoration(labelText: 'ชื่อรายการ'),
              autofocus: true,
            ),
            TextFormField(
              decoration: new InputDecoration(labelText: 'จำนวนเงิน'),

              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            number++;
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

