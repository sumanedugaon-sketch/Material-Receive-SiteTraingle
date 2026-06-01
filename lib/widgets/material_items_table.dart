import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class MaterialItemsTable extends StatefulWidget {
  const MaterialItemsTable({super.key});

  @override
  State<MaterialItemsTable> createState() => _MaterialItemsTableState();
}

class _MaterialItemsTableState extends State<MaterialItemsTable> {
  String selectedStatus = "Good";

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
          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Material Items",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.qr_code_2, size: 18),
                label: const Text("Scan Barcode / QR"),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  foregroundColor: const Color(0xFF6C63FF),
                  // text + icon color
                  side: const BorderSide(color: Color(0xFF6C63FF)),
                  // border color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7), // 🔥 pill shape
                  ),
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ITEM CARDS
          _itemCard(
            index: "1",
            icon: Icons.layers,
            color: const Color(0xFFE8F5E9),
            title: "HDHMR Board 18mm",
            subtitle: "Size: 8x4 ft",
            ordered: "25 Sheets",
            received: "20",
            unit: "Sheets",
          ),

          _itemCard(
            index: "2",
            icon: Icons.grid_view,
            color: const Color(0xFFF3E5F5),
            title: "Laminate Sheet (1mm)",
            subtitle: "Color: White Gloss",
            ordered: "12 Sheets",
            received: "12",
            unit: "Sheets",
          ),
          _itemCard(
            index: "3",
            icon: Icons.settings,
            color: const Color(0xFFFFF3E0),
            title: "Hettich Soft Close Hinges",
            subtitle: "Type: 110°",
            ordered: "24 Nos",
            received: "24",
            unit: "Nos",
          ),
          _itemCard(
            index: "4",
            icon: Icons.link,
            color: const Color(0xFFE3F2FD),
            title: "Channel 2\" GI",
            subtitle: "Size: 2 inch",
            ordered: "50 Nos",
            received: "45",
            unit: "Nos",
          ),
          _itemCard(
            index: "5",
            icon: Icons.circle_outlined,
            color: const Color(0xFFFFEBEE),
            title: "Edge Band 1mm",
            subtitle: "Color: White",
            ordered: "5 Rolls",
            received: "5",
            unit: "Rolls",
          ),

          const SizedBox(height: 12),

          DottedBorder(
            borderType: BorderType.RRect,
            radius: const Radius.circular(10),
            color: const Color(0xFF6C63FF),
            strokeWidth: 1.5,
            dashPattern: const [6, 3],
            // 🔥 dotted effect
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              child: const Center(
                child: Text(
                  "+ Add Another Item",
                  style: TextStyle(
                    color: Color(0xFF6C63FF),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ FIXED ITEM CARD (NAMED PARAMS)
  Widget _itemCard({
    required String index,
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String ordered,
    required String received,
    required String unit,
  }) {
    final controller = TextEditingController(text: received);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEAECEF)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "#$index",
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),

              const SizedBox(width: 10),

              // ICON ADDED BACK
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const Icon(Icons.camera_alt_outlined, color: Color(0xFF6C63FF)),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoBox("Ordered", ordered),

              // INPUT
              Column(
                children: [
                  Container(
                    width: 50,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF6C63FF)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextField(
                      controller: controller,
                      textAlign: TextAlign.center,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  const Text("Received", style: TextStyle(fontSize: 11)),
                ],
              ),

              _infoBox("Unit", unit),

              _statusBox(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoBox(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }

  Widget _statusBox() {
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedStatus,
          isDense: true,
          icon: const Icon(Icons.keyboard_arrow_down, size: 14),
          style: const TextStyle(color: Colors.green, fontSize: 12),
          items: const [
            DropdownMenuItem(value: "Good", child: Text("Good")),
            DropdownMenuItem(value: "Damage", child: Text("Damage")),
            DropdownMenuItem(value: "Short", child: Text("Short")),
          ],
          onChanged: (value) {
            setState(() {
              selectedStatus = value!;
            });
          },
        ),
      ),
    );
  }
}
