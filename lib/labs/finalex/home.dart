import 'package:labs_memory/labs/finalex/pull.dart';
import 'package:labs_memory/labs/finalex/push.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('6640206634 พงศกร กุดพรมมา'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const PushScreen();
                        },
                      ),
                    );
                  },
                  icon: Icon(Icons.login),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  label: Text('สร้างข้อมูล', style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const PullScreen();
                        },
                      ),
                    );
                  },
                  icon: Icon(Icons.app_registration_outlined),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  label: Text('ดึงข้อมูล', style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
