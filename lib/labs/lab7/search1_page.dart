// stl
import 'package:flutter/material.dart';
import 'package:labs_memory/labs/lab7/MySearchDelegate.dart';

class Search1Page extends StatelessWidget {
  const Search1Page({super.key});

  @override
  Widget build(BuildContext context) {
    // fscaff
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: MySearchDelegate());
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Container(),
    );
  }
}
