import 'package:flutter/material.dart';

class BottomMenuBar extends StatelessWidget {
  const BottomMenuBar({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF5B4CF0);
    const Color textColor = Colors.white; // 👈 white text for blue bg

    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: const BoxDecoration(
        color: Color(0xFF1F2937), // 🔵 BLUE BACKGROUND
      ),
      child: Row(
        children: [

          Expanded(
            child: _item(
              icon: Icons.grid_view_rounded,
              title: "Dashboard",
              color: textColor,
              onTap: () {},
            ),
          ),

          Expanded(
            child: _item(
              icon: Icons.inventory_2_outlined,
              title: "Projects",
              color: textColor,
              onTap: () {},
            ),
          ),

          Expanded(
            child: _item(
              icon: Icons.shopping_cart_outlined,
              title: "Procurement",
              color: textColor,
              onTap: () {},
            ),
          ),

          /// 🔥 ACTIVE ITEM (highlighted)
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.white, // 👈 contrast highlight
                borderRadius: BorderRadius.circular(12),
              ),
              child: _item(
                icon: Icons.inventory_2_outlined,
                title: "Inventory",
                color: primary,
                onTap: () {},
              ),
            ),
          ),

          Expanded(
            child: _item(
              icon: Icons.menu_rounded,
              title: "More",
              color: textColor,
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _item({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 26,
            color: color,
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}