import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_colors.dart';
import 'package:flutter_ui_task/utils/app_strings.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';
import 'package:flutter_ui_task/widgets/payment_card.dart';
import 'package:flutter_ui_task/widgets/period_selector.dart';
import 'package:flutter_ui_task/widgets/sales_charts_widget.dart';
import 'package:flutter_ui_task/widgets/summary_card.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  String selectedPeriod = AppStrings.periodToday;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          AppStrings.accountTitle,
          style: AppStyles.heading2,
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PeriodSelector(
                selectedPeriod: selectedPeriod,
                onPeriodChanged: (period) {
                  setState(() => selectedPeriod = period);
                },
              ),
              const SizedBox(height: 24),
              const SalesChart(),
              const SizedBox(height: 32),
              Text(
                AppStrings.paymentMode,
                style: AppStyles.heading3,
              ),
              const SizedBox(height: 16),
              _buildPaymentModes(),
              const SizedBox(height: 32),
              Text(
                AppStrings.financialSummary,
                style: AppStyles.heading3,
              ),
              const SizedBox(height: 16),
              _buildFinancialSummary(),
              const SizedBox(height: 32),
              _buildAdvancesSection(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentModes() {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              PaymentCard(
                icon: Icons.payments,
                label: AppStrings.cash,
                amount: AppStrings.cashAmount,
                iconColor: AppColors.orange,
                backgroundColor: AppColors.orangeLight,
              ),
              const SizedBox(height: 16),
              PaymentCard(
                icon: Icons.credit_card,
                label: AppStrings.card,
                amount: AppStrings.cardAmount,
                iconColor: AppColors.purple,
                backgroundColor: AppColors.purpleLight,
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            children: [
              PaymentCard(
                icon: Icons.phone_android,
                label: AppStrings.upi,
                amount: AppStrings.upiAmount,
                iconColor: AppColors.purple,
                backgroundColor: AppColors.purpleLight,
              ),
              const SizedBox(height: 16),
              PaymentCard(
                icon: Icons.account_balance,
                label: AppStrings.od,
                amount: AppStrings.odAmount,
                iconColor: AppColors.green,
                backgroundColor: AppColors.greenLight,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFinancialSummary() {
    return Row(
      children: [
        Expanded(
          child: SummaryCard(
            icon: Icons.shopping_basket,
            label: AppStrings.orders,
            amount: AppStrings.ordersAmount,
            iconColor: AppColors.blue,
            backgroundColor: AppColors.blueLight,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: SummaryCard(
            icon: Icons.account_balance_wallet,
            label: AppStrings.advances,
            amount: AppStrings.advancesAmount,
            iconColor: AppColors.green,
            backgroundColor: AppColors.greenLight,
          ),
        ),
      ],
    );
  }

  Widget _buildAdvancesSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.chartContainerDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.advances,
            style: AppStyles.heading3,
          ),
          const SizedBox(height: 12),
          const Text(
            AppStrings.advancesAmount,
            style: AppStyles.heading1,
          ),
        ],
      ),
    );
  }
}
