import 'package:flutter/material.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';

class AppBarButton extends StatelessWidget {
  const AppBarButton({
    super.key,
    required this.onTap,
    required this.icon,
    this.hasPaddingBetween = false,
  });
  final VoidCallback onTap;
  final IconData icon;
  final bool hasPaddingBetween;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.grey2,
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: EdgeInsets.all(hasPaddingBetween ? 8.0 : 0.0),
          child: Icon(icon, color: AppColors.black),
        ),
      ),
    );
  }
}
