import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:labs_memory/labs/lab8/main.dart';
import 'package:labs_memory/labs/lab8/provider/transaction_provider.dart';
import 'package:labs_memory/labs/lab8/transaction.dart';
import 'package:provider/provider.dart';

class FormScreen extends StatelessWidget {
  final formkey = GlobalKey<FormState>();
  final TitleController = TextEditingController();
  final AmountController = TextEditingController();
  //const FormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Form Screen'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: formkey,
          child: Column(
            children: [
              TextFormField(
                decoration: new InputDecoration(labelText: "ชื่อรายการ"),

                autofocus: true,
                controller: TitleController,
                validator: (String? str) {
                  if (str == '') {
                    return 'กรุณาป้อนชื่อรายการ';
                  }
                  return null;
                },
              ),
              TextFormField(
                decoration: new InputDecoration(labelText: "จํานวนเงิน"),

                keyboardType: TextInputType.number,
                controller: AmountController,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
                ],
                validator: (String? str) {
                  if (str!.isEmpty) return 'กรุณาป้อนชืจำนวนเงิน';
                  if (double.parse(str.toString()) <= 0)
                    return 'กรุณาป้อนตัวเลขเที่มากว่า 0';
                  // เช็กว่าแปลงเป็นตัวเลขได้จริง
                  final value = double.tryParse(str);
                  if (value == null) {
                    return 'กรุณาป้อนเฉพาะตัวเลขหรือทศนิยม';
                  }

                  return null;
                },
              ),
              TextButton(
                onPressed: () {
                  if (formkey.currentState!.validate()) {
                    var title = TitleController.text;
                    var amount = AmountController.text;
                    Transactions statement = Transactions(
                      title: title,
                      amount: double.parse(amount),
                      date: DateTime.now(),
                    );
                    var provider = Provider.of<TransactionProvider>(
                      context,
                      listen: false,
                    );
                    provider.addTransaction(statement);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return MyHomePage(title: "แอปรายจ่าย");
                        },
                      ),
                    );
                  }
                },
                child: Text("บันทึก"),
                style: TextButton.styleFrom(
                  textStyle: TextStyle(fontSize: 20),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
