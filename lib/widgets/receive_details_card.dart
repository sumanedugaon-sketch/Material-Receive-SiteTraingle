import 'package:flutter/material.dart';
import 'package:materialreceivesitetrangle/models/receive_details_model.dart';

class ReceiveDetailsCard extends StatelessWidget {
  const ReceiveDetailsCard({super.key, required this.data});

  final ReceiveDetailsModel data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE6E8EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔷 TITLE
          const Text(
            "Receive Details",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          // 🔥 THIN LINE UNDER TITLE
          Container(
            height: 1,
            width: double.infinity,
            color: const Color(0xFFE6E8EC),
          ),

          const SizedBox(height: 12),

          _rowItems([
            _item(
              icon: Icons.description_outlined,
              color: const Color(0xFFEDE7F6),
              title: "MR / PO Reference",
              value: "PO-2026-18",
            ),
            _item(
              icon: Icons.storefront_outlined,
              color: const Color(0xFFE3F2FD),
              title: "Supplier / Vendor",
              value: "Real Plast",
            ),
          ]),

          const SizedBox(height: 10),

          _rowItems([
            _item(
              icon: Icons.receipt_long_outlined,
              color: const Color(0xFFE8F5E9),
              title: "GRN / Receive ID",
              value: "GRN-2026-45",
            ),
            _item(
              icon: Icons.inventory_2_outlined,
              color: const Color(0xFFFFF3E0),
              title: "Delivery Challan No.",
              value: "DC-1025",
            ),
          ]),

          const SizedBox(height: 10),

          _rowItems([
            _item(
              icon: Icons.local_shipping_outlined,
              color: const Color(0xFFE3F2FD),
              title: "Vehicle No.",
              value: "BR01GA1234",
            ),
            _item(
              icon: Icons.calendar_today_outlined,
              color: const Color(0xFFF3E5F5),
              title: "Delivery Date",
              value: "22 May 2026, 11:30 AM",
            ),
          ]),
        ],
      ),
    );
  }

  // ✅ Equal size row
  Widget _rowItems(List<Widget> children) {
    return IntrinsicHeight(
      child: Row(
        children: children
            .map(
              (e) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: SizedBox(height: 75, child: e),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  // ✅ Fixed uniform card
  Widget _item({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEAECEF)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: Colors.black87),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
