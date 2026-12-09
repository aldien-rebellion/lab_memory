import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'ExchangeRate.dart';
import 'MoneyBox.dart';

void _unusedMain() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'pongsakorn6634',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  double money = 1;   
  Future<ExchangeRate> getExchangeRate() async {
    final url = Uri.parse(
      "https://v6.exchangerate-api.com/v6/${const String.fromEnvironment('EXCHANGE_RATE_API_KEY')}/latest/USD",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return exchangeRateFromJson(response.body);
    } else {
      throw Exception("Failed to load data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Exchange Rate"),
      ),
      body: FutureBuilder(
        future: getExchangeRate(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.done) {

            var result = snapshot.data as ExchangeRate;

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  // USD (base)
                  MoneyBox("USD", money, Colors.blue, 120),
                  SizedBox(height: 5),

                  // THB
                  MoneyBox(
                    "THB",
                    money * result.rates["THB"],
                    Colors.green,
                    100,
                  ),
                  SizedBox(height: 5),

                  // JPY
                  MoneyBox(
                    "JPY",
                    money * result.rates["JPY"],
                    Colors.orange,
                    100,
                  ),
                  SizedBox(height: 5),

                  // 🔥 เพิ่ม GBP (ปอนด์)
                  MoneyBox(
                    "GBP",
                    money * result.rates["GBP"],
                    const Color.fromARGB(255, 117, 13, 53),
                    100,
                  ),
                ],
              ),
            );
          }

          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}