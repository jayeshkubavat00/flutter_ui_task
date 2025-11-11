import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_colors.dart';
import 'package:flutter_ui_task/utils/app_strings.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';
import 'package:flutter_ui_task/widgets/feature_button.dart';
import 'package:flutter_ui_task/widgets/stat_card.dart';
import 'account_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppStyles.homeGradient,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildStatsCards(context),
              const SizedBox(height: 20),
              Container(
                color: AppColors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFinanceWorkSection(context),
                    const SizedBox(height: 30),
                    _buildOrdersEmployeesSection(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: AppStyles.headerIconDecoration,
            child: const Center(
              child: Icon(
                Icons.apps,
                color: AppColors.white,
                size: 24,
              ),
            ),
          ),
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: AppStyles.avatarDecoration.copyWith(
                  image: const DecorationImage(
                    image: NetworkImage('https://i.pravatar.cc/150?img=12'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                AppStrings.userName,
                style: AppStyles.bodyLarge,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: StatCard(
              title: AppStrings.todayShopPL,
              amount: AppStrings.shopPLAmount,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatCard(
              title: AppStrings.todayEmployeesPL,
              amount: AppStrings.employeePLAmount,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinanceWorkSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.financeWork,
          style: AppStyles.heading2,
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FeatureButton(
              icon: Icons.wallet,
              label: AppStrings.expenses,
              iconColor: AppColors.amber,
              backgroundColor: AppColors.amberLight,
            ),
            FeatureButton(
              icon: Icons.account_balance_wallet,
              label: AppStrings.account,
              iconColor: AppColors.green,
              backgroundColor: AppColors.greenLight,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AccountScreen()),
                );
              },
            ),
            FeatureButton(
              icon: Icons.access_time,
              label: AppStrings.lateWork,
              iconColor: AppColors.blue,
              backgroundColor: AppColors.blueLight,
              badge: 123,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FeatureButton(
              icon: Icons.list_alt,
              label: AppStrings.orderList,
              iconColor: AppColors.amber,
              backgroundColor: AppColors.amberMedium,
            ),
            FeatureButton(
              icon: Icons.inventory_2,
              label: AppStrings.readyPacket,
              iconColor: AppColors.primary,
              backgroundColor: AppColors.redLight,
              badge: 123,
            ),
            FeatureButton(
              icon: Icons.cancel,
              label: AppStrings.rejectedWork,
              iconColor: AppColors.pink,
              backgroundColor: AppColors.pinkLight,
              badge: 123,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOrdersEmployeesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.ordersEmployees,
          style: AppStyles.heading2,
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FeatureButton(
              icon: Icons.add_shopping_cart,
              label: AppStrings.newOrder,
              iconColor: AppColors.pink,
              backgroundColor: AppColors.pinkLight,
            ),
            FeatureButton(
              icon: Icons.shopping_cart_checkout_rounded,
              label: AppStrings.orderLimit,
              iconColor: AppColors.amber,
              backgroundColor: AppColors.amberMedium,
            ),
            FeatureButton(
              icon: Icons.qr_code_scanner,
              label: AppStrings.scanWork,
              iconColor: AppColors.blue,
              backgroundColor: AppColors.blueLight,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FeatureButton(
              icon: Icons.access_time,
              label: AppStrings.attendance,
              iconColor: AppColors.purple,
              backgroundColor: AppColors.purpleLight,
            ),
            FeatureButton(
              icon: Icons.people,
              label: AppStrings.employees,
              iconColor: AppColors.cyan,
              backgroundColor: AppColors.cyanLight,
            ),
            FeatureButton(
              icon: Icons.event_note,
              label: AppStrings.leaveRequests,
              iconColor: AppColors.amber,
              backgroundColor: AppColors.amberMedium,
              badge: 123,
            ),
          ],
        ),
      ],
    );
  }
}
