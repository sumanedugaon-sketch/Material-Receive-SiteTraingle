import 'package:flutter/material.dart';
import 'package:materialreceivesitetrangle/widgets/summary_card.dart';

class QuantitySummarySection extends StatelessWidget {
  const QuantitySummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔷 TITLE
            const Text(
              "Quantity Summary",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            /// 🔥 WRAP (NO OVERFLOW)
            LayoutBuilder(
              builder: (context, constraints) {
                double itemWidth = (constraints.maxWidth - 10) / 2;

                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    SizedBox(
                      width: itemWidth,
                      child: const SummaryCard(
                        title: "Total Items",
                        value: "5",
                        color: Color(0xFFF3F4F6),
                        titleColor: Color(0xFF6B7280),
                      ),
                    ),

                    SizedBox(
                      width: itemWidth,
                      child: const SummaryCard(
                        title: "Total Ordered",
                        value: "116",
                        color: Color(0xFFE6F4EA),
                        titleColor: Color(0xFF16A34A),
                      ),
                    ),

                    SizedBox(
                      width: itemWidth,
                      child: const SummaryCard(
                        title: "Total Received",
                        value: "106",
                        color: Color(0xFFE6F4EA),
                        titleColor: Color(0xFF059669),
                      ),
                    ),

                    SizedBox(
                      width: itemWidth,
                      child: const SummaryCard(
                        title: "Short Received",
                        value: "10",
                        color: Color(0xFFFDE8E8),
                        valueColor: Colors.red,
                        titleColor: Colors.red,
                      ),
                    ),

                    SizedBox(
                      width: itemWidth,
                      child: const SummaryCard(
                        title: "Extra Received",
                        value: "0",
                        color: Color(0xFFE8F0FE),
                        titleColor: Color(0xFF2563EB),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
