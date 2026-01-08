import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:car_rental_application/core/constants/app_fonts.dart';
import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String heading;
  final bool showSuffix;
  final bool showBack;
  final VoidCallback? onSuffixTap;
  final VoidCallback? onBackTap;

  const CustomAppbar({
    super.key,
    required this.heading,
    this.showSuffix = false,
    this.showBack = false,
    this.onSuffixTap,
    this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.backgroundColor,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          if (showBack)
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back, color: AppColors.black, size: 26),
            ),
          SizedBox(width: 10),
          Text(
            heading,
            style: AppFonts.heading.copyWith(fontWeight: FontWeight.w500),
          ),
          const Spacer(),

          if (showSuffix)
            InkWell(
              onTap: onSuffixTap,
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.white,
                    radius: 18,
                    child: Icon(
                      Icons.notifications_none_rounded,
                      size: 22,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: AppColors.greyText.withAlpha(120),
                    radius: 17,
                    child: Icon(Icons.person_2_rounded, color: AppColors.white),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(48);
}
