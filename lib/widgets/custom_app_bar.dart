import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../constants.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Top bar with logo and user actions
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  // PGA Tour Superstore Logo
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          FontAwesomeIcons.golfBall,
                          color: AppColors.white,
                          size: 16,
                        ),
                        SizedBox(width: AppSpacing.xs),
                        Text(
                          'PGA TOUR\nSUPERSTORE',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: AppSpacing.lg),

                  // Search Bar
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.lightGray),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'What can we help you find?',
                                  hintStyle: TextStyle(
                                    color: AppColors.mediumGray,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: AppSpacing.md),
                            child: Icon(
                              Icons.search,
                              color: AppColors.mediumGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: AppSpacing.lg),

                  // User actions
                  Row(
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.flag,
                            size: 16,
                            color: AppColors.mediumGray,
                          ),
                          SizedBox(width: AppSpacing.xs),
                          Text(
                            'United States',
                            style: AppTextStyles.bodyText,
                          ),
                        ],
                      ),
                      const SizedBox(width: AppSpacing.md),

                      const Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 16,
                            color: AppColors.mediumGray,
                          ),
                          SizedBox(width: AppSpacing.xs),
                          Text(
                            'Austin Store',
                            style: AppTextStyles.bodyText,
                          ),
                        ],
                      ),
                      const SizedBox(width: AppSpacing.md),

                      const Row(
                        children: [
                          Icon(
                            Icons.person,
                            size: 16,
                            color: AppColors.mediumGray,
                          ),
                          SizedBox(width: AppSpacing.xs),
                          Text(
                            'My Account',
                            style: AppTextStyles.bodyText,
                          ),
                        ],
                      ),
                      const SizedBox(width: AppSpacing.md),

                      Row(
                        children: [
                          const Icon(
                            Icons.shopping_cart,
                            size: 16,
                            color: AppColors.mediumGray,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.redAccent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              '0',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Navigation tabs
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  _buildNavTab('GOLF', false),
                  _buildNavTab('TENNIS', false),
                  _buildNavTab('LESSONS | FITTINGS | SERVICES', true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavTab(String title, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isActive ? AppColors.primaryBlue : Colors.transparent,
            width: 3,
          ),
        ),
      ),
      child: Text(
        title,
        style: AppTextStyles.navText.copyWith(
          color: isActive ? AppColors.primaryBlue : AppColors.darkGray,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(120);
}