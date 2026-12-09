import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';


import '../model/profile.dart';
import 'home.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  Profile profile = Profile();
  final Future<FirebaseApp> firebase = Firebase.initializeApp();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: firebase,
      builder: (context, snapshot) {
        // ❌ ถ้า error
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: Text("Error")),
            body: Center(child: Text("${snapshot.error}")),
          );
        }

        // ⏳ กำลังโหลด
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        // ✅ โหลดเสร็จ แสดงฟอร์ม
        return Scaffold(
          appBar: AppBar(title: Text('สร้างบัญชีผู้ใช้')),
          body: Container(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// EMAIL
                    Text('อีเมล', style: TextStyle(fontSize: 20)),
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      validator: MultiValidator([
                        RequiredValidator(errorText: "กรุณาป้อนอีเมล"),
                        EmailValidator(errorText: "รูปแบบอีเมลไม่ถูกต้อง"),
                      ]),
                      onSaved: (email) {
                        profile.email = email;
                      },
                    ),

                    SizedBox(height: 15),

                    /// PASSWORD
                    Text('รหัสผ่าน', style: TextStyle(fontSize: 20)),
                    TextFormField(
                      obscureText: true,
                      validator: RequiredValidator(
                        errorText: "กรุณาป้อนรหัสผ่าน",
                      ),
                      onSaved: (password) {
                        profile.password = password;
                      },
                    ),

                    SizedBox(height: 20),

                    /// BUTTON REGISTER
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.app_registration_rounded),
                        label: Text(
                          'ลงทะเบียน',
                          style: TextStyle(fontSize: 20),
                        ),
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            formKey.currentState!.save();

                            try {
                              await FirebaseAuth.instance
                                  .createUserWithEmailAndPassword(
                                    email: profile.email.toString(),
                                    password: profile.password.toString(),
                                  );

                              formKey.currentState!.reset();

                              final snackBar = SnackBar(
                                content: Text('สมัครสมาชิกเรียบร้อย'),
                              );

                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(snackBar);

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                              );
                            } on FirebaseAuthException catch (e) {
                              String message;

                              if (e.code == 'email-already-in-use') {
                                message = "อีเมลนี้ไม่สามารถใช้งานได้";
                              } else if (e.code == 'weak-password') {
                                message =
                                    "รหัสผ่านต้องมีความยาว 6 ตัวอักษรขึ้นไป";
                              } else {
                                message = e.message.toString();
                              }

                              final snackBar = SnackBar(content: Text(message));

                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(snackBar);
                            }
                          }
                        },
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
