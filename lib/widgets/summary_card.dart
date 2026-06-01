import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final Color? valueColor;
  final Color? titleColor; // 👈 ADD

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
    this.valueColor,
    this.titleColor, // 👈 ADD
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center, // 👈 better alignment
        children: [

          /// 🔹 TITLE
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: titleColor ?? Colors.black54, // 👈 CONTROL HERE
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 8),

          /// 🔹 VALUE
          Text(
            value,
            style: TextStyle(
              fontSize: 18, // 👈 thoda balanced for mobile
              fontWeight: FontWeight.bold,
              color: valueColor ?? Colors.black,
            ),
          ),

          const SizedBox(height: 4),

          /// 🔹 UNIT
          const Text(
            "Units",
            style: TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}