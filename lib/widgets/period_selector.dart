import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_colors.dart';
import 'package:flutter_ui_task/utils/app_strings.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';

class PeriodSelector extends StatelessWidget {
  final String selectedPeriod;
  final Function(String) onPeriodChanged;

  const PeriodSelector({
    super.key,
    required this.selectedPeriod,
    required this.onPeriodChanged,
  });

  @override
  Widget build(BuildContext context) {
    final periods = [
      AppStrings.periodToday,
      AppStrings.periodMonth,
      AppStrings.periodYear,
      AppStrings.periodOverall,
    ];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: AppStyles.periodSelectorDecoration,
      child: Row(
        children: periods.map((period) {
          final isSelected = selectedPeriod == period;
          return Expanded(
            child: GestureDetector(
              onTap: () => onPeriodChanged(period),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  period,
                  textAlign: TextAlign.center,
                  style: AppStyles.periodButtonText(isSelected),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
