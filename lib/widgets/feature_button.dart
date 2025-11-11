import 'package:flutter/material.dart';
import 'package:flutter_ui_task/utils/app_text_styles.dart';

class FeatureButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final Color backgroundColor;
  final int? badge;
  final VoidCallback? onTap;

  const FeatureButton({
    super.key,
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.backgroundColor,
    this.badge,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: (MediaQuery.of(context).size.width - 20) / 4,
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: AppStyles.featureIconDecoration(backgroundColor),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 32,
                  ),
                ),
                if (badge != null)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: AppStyles.badgeDecoration,
                      constraints:
                          const BoxConstraints(minWidth: 28, minHeight: 20),
                      child: Center(
                        child: Text(
                          '$badge',
                          style: AppStyles.badgeText,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppStyles.buttonLabel,
            ),
          ],
        ),
      ),
    );
  }
}
