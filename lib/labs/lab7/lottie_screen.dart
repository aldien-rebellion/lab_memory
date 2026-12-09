import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieScreen extends StatelessWidget {
  const LottieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lottie Animation'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Container(
        child: Lottie.network(
          'https://lottie.host/56b2ad63-a0e4-4c78-9376-26b548af1fbd/2kDrxRo433.json',
        ),
      ),
    );
  }
}
