import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:car_rental_application/core/constants/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSearchBar extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String hintText;
  final String? suffixIcon;
  final Color? backgroundColor;
  final VoidCallback? onClear;
  final VoidCallback? onFilterTap;

  const CustomSearchBar({
    super.key,
    this.controller,
    this.onChanged,
    required this.hintText,
    this.suffixIcon,
    this.onClear,
    this.backgroundColor,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.0, vertical: 10.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(30.0),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(13),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ],
        ),
        child: TextField(
          controller: controller,
          onChanged: onChanged,
          style: AppFonts.text16_w400bRC,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppFonts.label.copyWith(),
            prefixIcon: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SvgPicture.asset(
                "assets/images/search-status.svg",
                height: 22,
                width: 22,
                colorFilter: ColorFilter.mode(
                  AppColors.greyText,
                  BlendMode.srcIn,
                ),
              ),
            ),
            suffixIcon: suffixIcon != null
                ? GestureDetector(
                    onTap: onClear,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: SvgPicture.asset(
                        suffixIcon!,
                        height: 20,
                        width: 20,
                      ),
                    ),
                  )
                : null,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14.0,
              horizontal: 20.0,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
