import 'package:flutter/material.dart';
import 'package:labs_memory/labs/lab10/screen/login.dart';
import 'package:labs_memory/labs/lab10/screen/register.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register & Login with Firebase')),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset('assets/lab10/ass.png'),

             SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  icon: Icon(Icons.login),
                  label: Text('เข้าสู่ระบบ', style: TextStyle(fontSize: 20)),
                ),
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterScreen()),
                    );
                  },
                  icon: Icon(Icons.add),
                  label: Text('สร้างบัญชีใหม่', style: TextStyle(fontSize: 20)),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
