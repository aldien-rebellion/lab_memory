import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:labs_memory/labs/lab5na/LoadingPage.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:labs_memory/labs/lab5na/OnboardingPage.dart';

void _unusedMain() {
  //WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  //FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(const MyApp());
}

/*
void _unusedMain() {
  runApp(const MyApp());
}*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab5_na',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 214, 50, 9),
        ),
      ),
      //home: const MyHomePage(title: 'Lab5 pongsakorn Kutpromma'),
      home: const OnboardingPage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    initialization();
  }

  void initialization() async {
    showToast('ready in 3...');
    await Future.delayed(const Duration(seconds: 1));
    showToast('ready in 2...');
    await Future.delayed(const Duration(seconds: 1));
    showToast('ready in 1...');
    await Future.delayed(const Duration(seconds: 1));
    showToast('Go!');
    await Future.delayed(const Duration(seconds: 1));
    // FlutterNativeSplash.remove(); (native splash not used in merged app)
  }

  bool isLoading = false;
  @override
  Widget build(BuildContext context) => isLoading
      ? const Loadingpage()
      : Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Text(widget.title),
          ),
          body: Column(
            children: [
              ElevatedButton(
                onPressed: () async {
                  setState(() {
                    isLoading = true;
                  });
                  await Future.delayed(const Duration(seconds: 3));
                  setState(() {
                    isLoading = false;
                  });
                },
                child: Text('Load Data'),
              ),

              SpinKitRotatingCircle(color: Colors.white, size: 50.0),
              SpinKitFadingCircle(
                itemBuilder: (BuildContext context, int index) {
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      color: index.isEven ? Colors.red : Colors.green,
                    ),
                  );
                },
              ),
              SpinKitRing(color: Colors.red, size: 150.0),
            ],
          ),
          floatingActionButton: SpeedDial(
            icon: Icons.share, //รูปไอคอนแชร์
            activeIcon: Icons.close, //แสดงรูปไอคอนปิด หลังจากคลิกปุ่ม
            //animatedIcon: AnimatedIcons.menu_close, //รูปไอคอนเมนู เมื่อคลิกจะเป็นปุ่มปิด
            backgroundColor: const Color.fromARGB(
              255,
              228,
              28,
              201,
            ), //สีพื้นหลังของปุ่ม
            overlayColor: const Color.fromARGB(
              255,
              27,
              144,
              240,
            ), //สีพื้นหลังเวลากดปุ่ม
            overlayOpacity: 0.4, //ระดับสี
            spacing: 12, //ระยะห่างระหว่างปุ่มหลักและปุ่มย่อย
            spaceBetweenChildren: 12, //ระยะห่างระหว่างปุ่มย่อย
            children: [
              SpeedDialChild(
                child: const Icon(Icons.mail),
                backgroundColor: Colors.lime,
                label: 'Mail',
                onTap: () => showToast('Selected Mail...'),
              ),
              SpeedDialChild(
                child: const Icon(Icons.copy),
                backgroundColor: Colors.lightGreen,
                label: 'Copy',
                onTap: () => showToast('Selected Copy...'),
              ),
              SpeedDialChild(
                backgroundColor: Colors.transparent, // ต้องโปร่งใส
                label: 'facebook',
                onTap: () => showToast('Selected Facebook...'),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Colors.red,
                        Colors.orange,
                        Colors.yellow,
                        Colors.green,
                        Colors.blue,
                        Colors.indigo,
                        Colors.purple,
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: const Icon(
                    Icons.facebook,
                    color: Color.fromARGB(255, 15, 15, 15),
                  ),
                ),
              ),
              SpeedDialChild(
                child: const Icon(FontAwesomeIcons.twitter, color: Colors.cyan),
                label: "twitter",
                onTap: () => showToast('Selected Twitter...'),
              ),

              SpeedDialChild(
                backgroundColor: Colors.transparent, // ต้องโปร่งใส
                label: "google",
                onTap: () => showToast('Selected Google...'),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      colors: [
                        Colors.red,
                        Colors.orange,
                        Colors.yellow,
                        Colors.green,
                        Colors.blue,
                        Colors.indigo,
                        Colors.purple,
                        Colors.red,
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: const Icon(
                    FontAwesomeIcons.google,
                    color: Color.fromARGB(255, 109, 34, 34),
                  ),
                ),
              ),

              SpeedDialChild(
                child: const Icon(
                  FontAwesomeIcons.solidChessKnight,
                  color: Color.fromARGB(255, 18, 19, 124),
                ),
                label: "knight",
                onTap: () => showToast('Selected Knight...'),
              ),
            ],
          ),
        );
  showToast(String message) async {
    Fluttertoast.cancel();
    await Fluttertoast.showToast(msg: message, fontSize: 18);
  }
}
