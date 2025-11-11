import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_colors.dart';
import 'package:flutter_ui_task/utils/app_strings.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';

class SalesChart extends StatelessWidget {
  const SalesChart({super.key});

  @override
  Widget build(BuildContext context) {
    final months = AppStrings.months;
    final values = [200.0, 150.0, 100.0, 50.0, 10.0, 0.0, 0.0, 0.0];
    final maxValue = 200.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.chartContainerDecoration,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.netSales,
                    style: AppStyles.chartLabel,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppStrings.netSalesAmount,
                    style: AppStyles.heading1,
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Row(
                  children: [
                    Text(
                      AppStrings.year2025,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(Icons.arrow_drop_down,
                        size: 24, color: AppColors.textPrimary),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            height: 200,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(months.length, (index) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: double.infinity,
                              height: (values[index] / maxValue) * 200,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          months[index],
                          style: AppStyles.chartMonth,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
