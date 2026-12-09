import 'package:flutter/material.dart';

import 'firebase_setup.dart';
import 'labs/account/main.dart' as account;
import 'labs/dring_cafe/main.dart' as dring_cafe;
import 'labs/finalex/main.dart' as finalex;
import 'labs/flutter_application_1/main.dart' as app1;
import 'labs/flutter_application_2/main.dart' as app2;
import 'labs/lab5na/main.dart' as lab5;
import 'labs/lab7/main.dart' as lab7;
import 'labs/lab8/main.dart' as lab8;
import 'labs/lap9/main.dart' as lab9;
import 'labs/lap9_copy/main.dart' as lab9copy;
import 'labs/lab10/main.dart' as lab10;
import 'labs/lab12/main.dart' as lab12;
import 'labs/lab12test/main.dart' as lab12test;
import 'labs/lab14/main.dart' as lab14;
import 'labs/lab14_example/main.dart' as lab14ex;
import 'labs/listview/main.dart' as listview;
import 'labs/testmidterm/main.dart' as midterm;

void main() => runApp(const LabsHub());

class LabEntry {
  final String title;
  final String note;
  final Widget Function() build;
  final Future<void> Function()? init;
  const LabEntry(this.title, this.note, this.build, {this.init});
}

final labs = <LabEntry>[
  LabEntry('Account', 'basic UI', () => account.MyApp()),
  LabEntry('Drink Cafe', 'menu + money box', () => dring_cafe.MyApp()),
  LabEntry('Final Exam', 'REST client (needs local server)', () => finalex.MyApp()),
  LabEntry('Flutter Application 1', 'UI practice', () => app1.MyApp()),
  LabEntry('Flutter Application 2', 'UI practice', () => app2.MyApp()),
  LabEntry('Lab 5', 'loading + onboarding', () => lab5.MyApp()),
  LabEntry('Lab 7', 'drawer, lottie, books, search', () => lab7.MyApp()),
  LabEntry('Lab 8', 'sembast + provider', () => lab8.MyApp()),
  LabEntry('Lab 9', 'Firestore temperature (needs Firebase keys)', () => lab9.MyApp(),
      init: () => ensureFirebase('lap9').then((_) {})),
  LabEntry('Lab 9 (copy)', 'Firestore + list (needs Firebase keys)', () => lab9copy.MyApp(),
      init: () => ensureFirebase('lap9').then((_) {})),
  LabEntry('Lab 10', 'Firebase auth (needs Firebase keys)', () => lab10.MyApp(),
      init: () => ensureFirebase('lab10').then((_) {})),
  LabEntry('Lab 12', 'exchange rate (needs API key)', () => lab12.MyApp()),
  LabEntry('Lab 12 test', 'exchange rate (needs API key)', () => lab12test.MyApp()),
  LabEntry('Lab 14', 'login/register REST (needs local server)', () => lab14.MyApp()),
  LabEntry('Lab 14 example', 'login/register REST (needs local server)', () => lab14ex.MyApp()),
  LabEntry('ListView', 'list practice', () => listview.MyApp()),
  LabEntry('Midterm test', 'midterm exercise', () => midterm.MyApp()),
];

class LabsHub extends StatelessWidget {
  const LabsHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Labs Memory',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: const HubPage(),
    );
  }
}

class HubPage extends StatelessWidget {
  const HubPage({super.key});

  Future<void> _open(BuildContext context, LabEntry lab) async {
    final nav = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await lab.init?.call();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Cannot start ${lab.title}: $e')));
      return;
    }
    nav.push(MaterialPageRoute(builder: (_) => LabHost(child: lab.build())));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Labs Memory')),
      body: ListView.separated(
        itemCount: labs.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) => ListTile(
          leading: CircleAvatar(child: Text('${i + 1}')),
          title: Text(labs[i].title),
          subtitle: Text(labs[i].note),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _open(context, labs[i]),
        ),
      ),
    );
  }
}

/// Shows a lab (which has its own MaterialApp) with a floating button to go back to the hub.
class LabHost extends StatelessWidget {
  final Widget child;
  const LabHost({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned(
          left: 8,
          top: 40,
          child: Material(
            color: Colors.black54,
            shape: const CircleBorder(),
            child: IconButton(
              icon: const Icon(Icons.home, color: Colors.white),
              tooltip: 'Back to hub',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
      ],
    );
  }
}
