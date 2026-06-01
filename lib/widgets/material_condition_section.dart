import 'package:flutter/material.dart';

class MaterialConditionSection extends StatefulWidget {
  const MaterialConditionSection({super.key});

  @override
  State<MaterialConditionSection> createState() =>
      _MaterialConditionSectionState();
}

class _MaterialConditionSectionState
    extends State<MaterialConditionSection> {
  String selectedValue = "Good";
  bool isChecked = false;

  /// =========================
  /// OPTION TILE
  /// =========================
  Widget _buildOption({
    required String title,
    required String subtitle,
    required String value,
  }) {
    final isSelected = selectedValue == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedValue = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
            width: 1.2,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSelected
              ? Colors.blue.withOpacity(0.06)
              : Colors.white,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// RADIO BUTTON
            Radio<String>(
              value: value,
              groupValue: selectedValue,
              activeColor: Colors.deepPurple,
              onChanged: (val) {
                setState(() {
                  selectedValue = val!;
                });
              },
            ),

            const SizedBox(width: 6),

            /// TEXT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  /// =========================
  /// BUILD UI
  /// =========================
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HEADER
            const Text(
              "Material Condition",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 18),

            /// OPTIONS
            _buildOption(
              title: "Good",
              subtitle: "Material received in good condition",
              value: "Good",
            ),

            _buildOption(
              title: "Minor Damage",
              subtitle: "Material has minor damage",
              value: "Minor",
            ),

            _buildOption(
              title: "Damaged",
              subtitle: "Material has major damage",
              value: "Damaged",
            ),

            const SizedBox(height: 8),

            /// CHECKBOX + TEXT
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: isChecked,
                  activeColor: Colors.deepPurple,
                  onChanged: (val) {
                    setState(() {
                      isChecked = val!;
                    });
                  },
                ),

                const SizedBox(width: 4),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Short / Extra Received",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "Mark if quantity is short or extra",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}