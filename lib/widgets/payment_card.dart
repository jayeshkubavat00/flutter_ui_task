import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';

class PaymentCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String amount;
  final Color iconColor;
  final Color backgroundColor;

  const PaymentCard({
    super.key,
    required this.icon,
    required this.label,
    required this.amount,
    required this.iconColor,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: AppStyles.borderedCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 10),
              Text(
                label,
                style: AppStyles.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            amount,
            style: AppStyles.cardAmountLarge,
          ),
        ],
      ),
    );
  }
}
