import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:labs_memory/firebase_setup.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:labs_memory/labs/lap9/model/student.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  Student mystudent = Student();
  final Future<FirebaseApp> firebase = ensureFirebase('lap9');
  CollectionReference _studentCollection = FirebaseFirestore.instance
      .collection('students');

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: firebase,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text('Error')),
            body: Center(child: Text('${snapshot.error}')),
          );
        }
        if (snapshot.connectionState == ConnectionState.done) {}
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: const Text('แบบฟอร์มบันทึกข้อมูล'),
          ),
          body: Container(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ชื่อ', style: TextStyle(fontSize: 20)),
                    TextFormField(
                      validator: RequiredValidator(errorText: "กรุณากรอกชื่อ"),
                      onSaved: (value) {
                        mystudent.fname = value;
                      },
                    ),
                    SizedBox(height: 15),
                    Text('นามสกุล', style: TextStyle(fontSize: 20)),
                    TextFormField(
                      validator: RequiredValidator(
                        errorText: "กรุณากรอกนามสกุล",
                      ),
                      onSaved: (value) {
                        mystudent.lname = value;
                      },
                    ),
                    SizedBox(height: 15),
                    Text('อีเมล', style: TextStyle(fontSize: 20)),
                    TextFormField(
                      validator: MultiValidator([
                        EmailValidator(errorText: "กรุณากรอกอีเมลให้ถูกต้อง"),
                        RequiredValidator(errorText: "กรุณากรอกอีเมล"),
                      ]),
                      onSaved: (value) {
                        mystudent.email = value;
                      },
                      keyboardType: TextInputType.emailAddress,
                    ),
                    SizedBox(height: 15),
                    Text('อุณหภูมิ', style: TextStyle(fontSize: 20)),
                    TextFormField(
                      validator: RequiredValidator(
                        errorText: "กรุณากรอกอุณหภูมิ",
                      ),
                      onSaved: (value) {
                        mystudent.temp = value;
                      },
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (!_formKey.currentState!.validate()) {
                            _formKey.currentState!.save();
                            await _studentCollection.add({
                              'fname': mystudent.fname,
                              'lname': mystudent.lname,
                              'email': mystudent.email,
                              'temp': mystudent.temp,
                            });
                            print("${mystudent.fname}");
                            print("${mystudent.lname}");
                            print("${mystudent.email}");
                            print("${mystudent.temp}");
                          }
                        },
                        child: Text('บันทึก'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          textStyle: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/*FutureBuilder(
      future: firebase,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text('Error')),
            body: Center(child: Text('${snapshot.error}')), 
          ); 
        }
        if (snapshot.connectionState == ConnectionState.done) {}
        return Scaffold(
          body: Center(child: CircularProgressIndicator()), 
        ); 
      },
    );*/
