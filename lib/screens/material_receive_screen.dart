import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/text_styles.dart';
import '../widgets/bottom_menubar.dart';
import '../widgets/material_condition_section.dart';
import '../widgets/project_card.dart';
import '../widgets/receive_details_card.dart';
import '../widgets/material_items_table.dart';
import '../widgets/received_photo_section.dart';
import '../widgets/receiver_inspection_section.dart';
import '../widgets/quantity_summary_section.dart';
import '../widgets/bottom_action_buttons.dart';
import '../models/receive_details_model.dart';

class MaterialReceiveScreen extends StatelessWidget {
  const MaterialReceiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final ReceiveDetailsModel details = ReceiveDetailsModel(
      po: "PO-2026-18",
      supplier: "Real Plast",
      grn: "GRN-2026-45",
      challan: "DC-1025",
      vehicle: "BR01GA1234",
      date: "22 May 2026",
    );

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),

        title: SizedBox(
          width: width * 0.6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Material Receive", style: AppTextStyles.title),
              SizedBox(height: 2),
              Text(
                "Record received materials at site/warehouse",
                style: AppTextStyles.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),

        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            child: Stack(
              children: [
                const Icon(Icons.notifications_none, color: Colors.black),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      "12",
                      style: TextStyle(fontSize: 9, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: Colors.black),
          SizedBox(width: width * 0.03),
        ],
      ),

      // ✅ BODY
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(width * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔷 Project Card
              const ProjectCard(),

              SizedBox(height: width * 0.04),

              // 🔷 Receive Details
              ReceiveDetailsCard(data: details),

              SizedBox(height: width * 0.04),

              // 🔥 Material Items Table
              const MaterialItemsTable(),

              SizedBox(height: width * 0.04),

              // 📸 Photos Section
              const ReceivedPhotosSection(),

              SizedBox(height: width * 0.04),

              // 👤 Receiver & Inspection
              const ReceiverInspectionSection(),

              const MaterialConditionSection(),

              SizedBox(height: width * 0.04),

              // 📊 Summary
              const QuantitySummarySection(),

              const BottomActionButtons(),
            ],
          ),
        ),
      ),

      // 🔻 Bottom Buttons
      bottomNavigationBar: const BottomMenuBar(),
    );
  }
}
