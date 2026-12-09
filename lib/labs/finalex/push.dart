import 'dart:convert';

import 'package:labs_memory/labs/finalex/pull.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:http/http.dart' as http;

class PushScreen extends StatefulWidget {
  const PushScreen({super.key});

  @override
  State<PushScreen> createState() => _PushScreenState();
}

class _PushScreenState extends State<PushScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final id = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("สร้างข้อมูล")),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ชื่อ', style: TextStyle(fontSize: 20)),
                TextFormField(
                  validator: RequiredValidator(errorText: 'กรุณาป้อนชื่อ'),
                  controller: name,
                ),
                SizedBox(height: 15),

                SizedBox(height: 15),
                Text('รหัสผ่าน', style: TextStyle(fontSize: 20)),
                TextFormField(
                  obscureText: false,
                  validator: RequiredValidator(errorText: 'กรุณาป้อนรหัสนิสิต'),
                  controller: id,
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        await registerAPI(name.text, id.text).then((res) {
                          if (res.statusCode == 200)
                            _showCompleteDialog(context, "บันทึกเรียบร้อย");
                          else
                            _showDialog(context, res.body);
                        });
                      }
                    },
                    icon: Icon(Icons.app_registration_rounded),
                    label: Text('บันทึก', style: TextStyle(fontSize: 20)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // สร้างฟังก์ชัน registerAPI สำหรับส่งข้อมูลไปหา Node.js
  Future<http.Response> registerAPI(String name, String id) async {
    // ใช้ 10.0.2.2 สำหรับ Android Emulator
    var url =
        "https://petstore.swagger.io/v2/pet"; // ระวังอย่าเขียนผิดเป็น login นะครับ

    var body = {'name': name, 'id': id};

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

  void _showCompleteDialog(BuildContext context, String msg) {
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
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return PullScreen();
                    },
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
