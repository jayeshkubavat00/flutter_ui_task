import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_colors.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';

class NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? AppColors.primaryDark : AppColors.textTertiary,
            size: 26,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppStyles.navText(isSelected),
          ),
        ],
      ),
    );
  }
}
