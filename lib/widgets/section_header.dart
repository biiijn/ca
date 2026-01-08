import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_fonts.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onViewAllTap;
  final bool showViewAll;

  const SectionHeader({
    Key? key,
    required this.title,
    this.onViewAllTap,
    this.showViewAll = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppFonts.text16_w500bRF.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (showViewAll)
            GestureDetector(
              onTap: onViewAllTap,
              child: Text(
                'View All',
                style: AppFonts.text16_w400bRC.copyWith(
                  fontSize: 13,
                  color: AppColors.greyText,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
