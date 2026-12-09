//stl
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loadingpage extends StatelessWidget {
  const Loadingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: SpinKitSpinningLines(color: Colors.blue, size: 150.0));
  }
}
