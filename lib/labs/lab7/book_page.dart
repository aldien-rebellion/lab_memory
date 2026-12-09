import 'package:flutter/material.dart';
import 'package:labs_memory/labs/lab7/book.dart';

class BookPage extends StatelessWidget {
  final Book book;
  const BookPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Image.network(
        book.urlImage,
        width: double.infinity,
        height: 300,
        fit: BoxFit.contain,
      ),
    );
  }
}
