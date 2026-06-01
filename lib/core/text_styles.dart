import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {

  // 🔷 AppBar / Screen Title
  static const title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  // 🔷 Subtitle / Description
  static const subtitle = TextStyle(
    fontSize: 14,
    color: AppColors.secondaryText,
  );

  // 🔷 Card Title
  static const cardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  // 🔷 Small text (location / id)
  static const small = TextStyle(
    fontSize: 13,
    color: AppColors.secondaryText,
  );

  // 🔷 Green status text
  static const greenText = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.greenText,
  );

  // 🔷 Heading (cards / sections)
  static const heading = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  // 🔷 Label (field title)
  static const label = TextStyle(
    fontSize: 13,
    color: AppColors.secondaryText,
  );

  // 🔷 Value (important data)
  static const value = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );
}