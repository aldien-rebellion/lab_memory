import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WelcomeScreen extends StatefulWidget {
  String data; // 1. ลบคำว่า final ออกจากบรรทัดนี้

  WelcomeScreen({
    super.key,
    required this.data,
  }); // 2. ลบคำว่า const ออกจากบรรทัดนี้ด้วย

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  // ลบช่องว่างออกแล้ว
  String token = '';

  @override
  Widget build(BuildContext context) {
    print(widget.data);
    print(token);
    if (widget.data != '') {
      Map<String, dynamic> map = jsonDecode(widget.data);
      token = map['token'];
    }
    return Scaffold(
      appBar: AppBar(title: Text('Welcome')),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(
            children: [
              Text('Your token : ' + token, style: TextStyle(fontSize: 20)),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  await homeAPI(token).then((res) {
                    _showDialog(context, res.body);
                  });
                },
                child: Text('Connect Home with token'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  await specialAPI(token).then((res) {
                    _showDialog(context, res.body);
                  });
                },
                child: Text('Connect Special with token'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    widget.data = '';
                    token = '';
                  });
                },
                child: Text('Clear token'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDialog(BuildContext context, String msg) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: new Text(""),
          content: new Text(msg),
          actions: <Widget>[
            TextButton(
              child: Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

/*
Future<http.Response> homeAPI(String token) async {
  var url = "http://10.0.2.2:3000/api/home";
  var response = await http.get(Uri.parse(url), headers: {"auth-token": token});
  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
  return response;
}

Future<http.Response> specialAPI(String token) async {
  var url = "http://10.0.2.2:3000/api/user/special";
  var response = await http.get(
    Uri.parse(url),
    headers: {"Authorization": "Bearer " + token},
  );
  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
  return response;
}
*/
Future<http.Response> homeAPI(String token) async {
  // ✅ แก้เป็น localhost
  var url = "http://localhost:3000/api/home";
  var response = await http.get(Uri.parse(url), headers: {"auth-token": token});
  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
  return response;
}

Future<http.Response> specialAPI(String token) async {
  // ✅ แก้เป็น localhost
  var url = "http://localhost:3000/api/user/special";
  var response = await http.get(
    Uri.parse(url),
    headers: {"Authorization": "Bearer " + token},
  );
  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
  return response;
}
