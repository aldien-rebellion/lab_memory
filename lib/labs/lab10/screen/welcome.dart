import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'home.dart';

class WelcomeScreen extends StatelessWidget {
  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Welcome")),
     body: Stack(
  children: [
    Positioned.fill(
      child: Image.asset(
        'assets/lab10/art.png',
        fit: BoxFit.cover, // ทำให้รูปเต็มจอ
      ),
    ),
    Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "ยินดีต้อนรับ ${auth.currentUser!.email}",
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            child: Text("ออกจากระบบ"),
            onPressed: () async {
              await auth.signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
              );
            },
          ),
        ],
      ),
    ),
  ],
),
    );
  }
}
