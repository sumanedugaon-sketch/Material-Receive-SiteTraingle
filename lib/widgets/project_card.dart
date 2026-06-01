import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/text_styles.dart';

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.all(width * 0.035),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔷 IMAGE (BIGGER)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              "assets/images/kitchen image.jpg", // ⚠️ space remove करो
              height: 75, // ✅ bigger image
              width: 95,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 85,
                  width: 85,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.image, color: Colors.grey),
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          // 🔷 TEXT SECTION
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔶 TITLE + STATUS (SAME LINE PERFECT)
                Row(
                  children: [
                    // TITLE (1 LINE ONLY)
                    Expanded(
                      child: Text(
                        "Sharma Residence - 3BHK Interior",
                        style: AppTextStyles.cardTitle.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1, // ✅ single line
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    // STATUS
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.lightGreen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            "In Progress",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.greenText,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.keyboard_arrow_down,
                            size: 16,
                            color: AppColors.greenText,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // 🔶 LOCATION (1 LINE)
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: AppColors.secondaryText, // ✅ icon same tone
                    ),
                    const SizedBox(width: 4),

                    Expanded(
                      child: Text(
                        "Site: Boring Road, Patna, Bihar - 800001",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500, // ✅ readable
                          color: AppColors.secondaryText, // ✅ same color as icon
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // 🔶 PROJECT ID (1 LINE)
                Row(
                  children: [
                    Icon(
                      Icons.badge_outlined,
                      size: 16,
                      color: AppColors.secondaryText, // ✅ icon soft color
                    ),
                    const SizedBox(width: 4),

                    Expanded(
                      child: Text(
                        "Project ID: ST-PAT-2026-0125",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500, // ✅ slightly bold
                          color: AppColors.secondaryText, // ✅ same color as icon
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
