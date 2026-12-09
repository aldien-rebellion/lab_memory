import 'package:confetti/confetti.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:labs_memory/labs/lab7/form_screen.dart';
import 'navigation_drawer.dart' as myNavy;

void _unusedMain() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '6634Lab7',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'FDHP Pongsakorn'),
      debugShowCheckedModeBanner: false,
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
  bool isPlaying = false;
  final confettiCtrl = ConfettiController();

  @override
  void initState() {
    super.initState();

    confettiCtrl.addListener(() {
      setState(() {
        isPlaying = confettiCtrl.state == ConfettiControllerState.playing;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FormScreen()),
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      drawer: const myNavy.NavigationDrawer(),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.blueAccent,
        items: <Widget>[
          Icon(Icons.add, size: 30),
          Icon(Icons.list, size: 30),
          Icon(Icons.compare_arrows, size: 30),
          Icon(Icons.cruelty_free, size: 30),
          Icon(
            Icons.play_circle,
            size: 30,
            color: Color.fromARGB(255, 250, 37, 204),
          ),
        ],
        color: Color.fromARGB(255, 250, 175, 37),
        onTap: (index) {
          //Handle button tap
        },
      ),
      body: Column(
        children: [
          ElevatedButton(
            child: Text(isPlaying ? 'Stop 😍' : 'Celebrate 🥳'),
            onPressed: () {
              if (isPlaying) {
                confettiCtrl.stop();
              } else {
                confettiCtrl.play();
              }
            },
            style: ElevatedButton.styleFrom(
              fixedSize: const Size(300, 80),
              textStyle: const TextStyle(fontSize: 28),
            ),
          ),
          ConfettiWidget(
            confettiController: confettiCtrl,
            shouldLoop: true,

            /// set direction
            // blastDirection: -pi / 2, //up
            // blastDirection: 0, //right
            // blastDirection: pi / 2, //down
            // blastDirection: pi, //left
            blastDirectionality: BlastDirectionality.explosive, //all
            /// set emission count
            emissionFrequency: 0.5, // 0.0 -> 1.0
            numberOfParticles: 20,

            /// set intensity
            minBlastForce: 10,
            maxBlastForce: 100,

            /// set speed
            gravity: 1.0, // 0.0 -> 1.0
            /// set shape or size
            createParticlePath: (size) {
              final path = Path();

              path.addOval(Rect.fromCircle(center: Offset.zero, radius: 6));
              return path;
            },

            /// set colors
            colors: const [
              Colors.red,
              Colors.green,
              Colors.yellow,
              Colors.blue,
              Colors.purpleAccent,
            ],
          ),
          RatingBar.builder(
            initialRating: 3,
            minRating: 1,
            direction: Axis.horizontal,
            allowHalfRating: true,
            itemCount: 5,
            itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
            itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
            onRatingUpdate: (rating) {
              print(rating);
            },
          ),
        ],
      ),
    );
  }
}
