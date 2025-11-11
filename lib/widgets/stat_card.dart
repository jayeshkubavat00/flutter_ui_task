import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_colors.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String amount;

  const StatCard({
    super.key,
    required this.title,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppStyles.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AutoSizeText(
            title,
            style: AppStyles.cardTitle,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AutoSizeText(
                amount,
                style: AppStyles.cardAmount,
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.trending_down,
                color: AppColors.primary,
                size: 24,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
