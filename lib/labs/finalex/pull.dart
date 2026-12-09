import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:http/http.dart' as http;

class PullScreen extends StatefulWidget {
  const PullScreen({super.key});

  @override
  State<PullScreen> createState() => _PullScreenState();
}

class _PullScreenState extends State<PullScreen> {
   String name = '';

  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final id = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ดึงข้อมูล")),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              
                
                SizedBox(height: 15),
                Text('รหัสผ่าน', style: TextStyle(fontSize: 20)),
                TextFormField(
                  obscureText: true,
                  validator: RequiredValidator(errorText: 'กรุณาป้อนรหัสผ่าน'),
                  controller: id,
                ),
                AppBar(title: Text("ชื่อผู้ใช้ :" + name)),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        await loginAPI(email.text, id.text).then((res) {
                          if (res.statusCode == 200) {
                            name = json.decode(res.body)['name'];
                              
                          } else
                            _showDialog(context, res.body);
                        });
                      }
                    },
                    icon: Icon(Icons.login),
                    label: Text(
                      'ลงชื่อเข้าใช้',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // เรียก API แลป 13
  Future<http.Response> loginAPI(String? email, String? password) async {
    //for android emulator using 10.0.2.2 instead localhost
    var url = "https://petstore.swagger.io/v2/pet/id";
    //var url = "http://10.0.2.2:3000/api/user/login";
    var body = {'email': email, 'password': password};

    var response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode(body),
    );
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');
    return response;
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
  var url = "https://petstore.swagger.io/v2/pet/id";
  var response = await http.get(Uri.parse(url), headers: {"auth-token": token});
  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
  return response;
}

Future<http.Response> specialAPI(String token) async {
  // ✅ แก้เป็น localhost
  var url = "https://petstore.swagger.io/v2/pet/id";
  var response = await http.get(
    Uri.parse(url),
    headers: {"Authorization": "Bearer " + token},
  );
  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
  return response;
}
