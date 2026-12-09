import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MoneyBox extends StatelessWidget {
  final String title; // ชื่อ เช่น รายรับ, รายจ่าย, คงเหลือ
  final double amount; // จำนวนเงิน
  final Color color; // สีของกล่อง
  final double height; // ความสูงของกล่อง

  const MoneyBox({
    super.key,
    required this.title,
    required this.amount,
    required this.color,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // ชื่อกล่อง
          Expanded(
            flex: 1,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // จำนวนเงิน
          Expanded(
            flex: 1,
            child: Text(
              '${NumberFormat("#,###.00").format(amount)}',

              //NumberFormat("#,##0.00").format(amount),
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 26,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
