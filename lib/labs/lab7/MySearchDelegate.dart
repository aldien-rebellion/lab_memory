import 'package:flutter/material.dart';

class MySearchDelegate extends SearchDelegate {
  //ลิสตัวเลือก
  List<String> searchResults = [
    'Americano',
    'Espresso',
    'Cappuccino',
    'Latte',
    'Mocha',
    'Ambutukam',
  ];

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      //กำหนดปุ่มลบข้อความในช่องค้นหา
      IconButton(
        onPressed: () {
          if (query.isEmpty) {
            close(context, null);
          } else {
            query = '';
          }
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    //กำหนดปุ่มย้อนกลับ
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    //แสดงข้อความที่เลือกจากตัวเลือกบนหน้าจอ
    return Center(
      child: Text(
        query,
        style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    //แสดงรายการตัวเลือกโดยนำคำที่ค้น มาหาในลิสตัวเลือก
    List<String> suggestions = searchResults.where(((element) {
      final result = element.toLowerCase(); //แปลงตัวอักษรเป็นพิมพ์เล็ก
      final input = query.toLowerCase();

      return result.contains(input);
    })).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = suggestions[index];

        return ListTile(
          title: Text(suggestion),
          onTap: () {
            query = suggestion;

            showResults(context);
          },
        );
      },
    );
  }
}
