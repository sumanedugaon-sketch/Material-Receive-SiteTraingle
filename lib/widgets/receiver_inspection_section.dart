import 'package:flutter/material.dart';

class ReceiverInspectionSection extends StatefulWidget {
  const ReceiverInspectionSection({super.key});

  @override
  State<ReceiverInspectionSection> createState() =>
      _ReceiverInspectionSectionState();
}

class _ReceiverInspectionSectionState extends State<ReceiverInspectionSection> {
  final TextEditingController _notesController = TextEditingController();
  int maxLength = 200;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            const Text(
              "Receiver & Inspection",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 18),

            /// RECEIVED BY
            _buildLabel("Received By *"),
            const SizedBox(height: 6),

            _buildDropdown(
              value: "Amit Kumar (Site Supervisor)",
              items: const [
                "Amit Kumar (Site Supervisor)",
                "Rahul Singh (Manager)",
              ],
            ),

            const SizedBox(height: 16),

            /// INSPECTED BY
            _buildLabel("Inspected By *"),
            const SizedBox(height: 6),

            _buildDropdown(
              value: "Gyan Kumar (Project Coordinator)",
              items: const [
                "Gyan Kumar (Project Coordinator)",
                "Vikas Sharma (Engineer)",
              ],
            ),

            const SizedBox(height: 16),

            /// NOTES
            _buildLabel("Notes"),
            const SizedBox(height: 6),

            _buildNotesField(),

            const SizedBox(height: 6),

            /// 🔥 CHARACTER COUNT
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "${_notesController.text.length}/$maxLength",
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ✅ LABEL WITH RED STAR
  Widget _buildLabel(String text) {
    if (text.contains("*")) {
      final parts = text.split("*");

      return RichText(
        text: TextSpan(
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          children: [
            TextSpan(text: parts[0]),
            const TextSpan(
              text: "*",
              style: TextStyle(
                color: Colors.red, // 🔴 RED STAR
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
    );
  }

  /// DROPDOWN
  Widget _buildDropdown({required String value, required List<String> items}) {
    return DropdownButtonFormField<String>(
      value: value,
      icon: const Icon(Icons.keyboard_arrow_down),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: (val) {},
    );
  }

  /// NOTES FIELD
  Widget _buildNotesField() {
    return TextField(
      controller: _notesController,
      maxLength: maxLength,
      maxLines: 4,
      onChanged: (value) {
        setState(() {});
      },
      decoration: InputDecoration(
        counterText: "",
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        hintText:
            "All materials received in good condition. Board edges are intact.",
        hintStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
