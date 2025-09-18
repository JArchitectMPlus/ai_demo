import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/lesson_card.dart';
import '../widgets/custom_button.dart';
import '../constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Curbside Caddie Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              decoration: const BoxDecoration(
                color: AppColors.brightGreen,
              ),
              child: Center(
                child: Text(
                  'CURBSIDE CADDIE: BUY ONLINE & PICK UP CURBSIDE - LEARN MORE',
                  style: AppTextStyles.buttonText.copyWith(
                    fontSize: 12,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
            ),

            // Hero Section
            _buildHeroSection(),

            // Secondary Navigation
            _buildSecondaryNav(),

            const SizedBox(height: AppSpacing.xxl),

            // Most Popular Section
            _buildMostPopularSection(),

            const SizedBox(height: AppSpacing.xxl),

            // Bottom Image Section
            _buildBottomImageSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      height: 500.h,
      child: Stack(
        children: [
          // Background with golf lesson image
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.black87,
                  Colors.black54,
                  Colors.transparent,
                ],
              ),
            ),
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(AppImages.heroBackgroundImage),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Dark overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.black.withOpacity(0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // Content
          Positioned(
            left: AppSpacing.xxl,
            top: AppSpacing.xxl,
            bottom: AppSpacing.xxl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'GOLF LESSONS',
                  style: AppTextStyles.headingLarge.copyWith(
                    fontSize: 64.sp,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3.0,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'CERTIFIED GOLF INSTRUCTORS',
                  style: AppTextStyles.subheading.copyWith(
                    fontSize: 18.sp,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                CustomButton(
                  text: 'BOOK NOW AT YOUR STORE',
                  onPressed: () {},
                  width: 280.w,
                  height: 50.h,
                ),
              ],
            ),
          ),

          // Navigation arrows
          Positioned(
            left: AppSpacing.md,
            top: 0,
            bottom: 0,
            child: Center(
              child: IconButton(
                onPressed: () {
                  if (_currentPage > 0) {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                icon: const Icon(
                  Icons.chevron_left,
                  color: AppColors.white,
                  size: 32,
                ),
              ),
            ),
          ),

          Positioned(
            right: AppSpacing.md,
            top: 0,
            bottom: 0,
            child: Center(
              child: IconButton(
                onPressed: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                icon: const Icon(
                  Icons.chevron_right,
                  color: AppColors.white,
                  size: 32,
                ),
              ),
            ),
          ),

          // Page indicators
          Positioned(
            bottom: AppSpacing.lg,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == _currentPage
                        ? AppColors.white
                        : AppColors.white.withOpacity(0.5),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryNav() {
    final navItems = [
      'LESSONS',
      'FITTINGS',
      'LEARNING CENTER',
      'TRADE-INS',
      'REPAIR',
      'EVENTS',
      'GIFTING',
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.lightGray),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: navItems.map((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Text(
                item,
                style: AppTextStyles.navText.copyWith(
                  fontWeight: item == 'LESSONS' ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildMostPopularSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Column(
        children: [
          Text(
            'MOST POPULAR',
            style: AppTextStyles.headingMedium.copyWith(
              color: AppColors.primaryBlue,
              fontSize: 16.sp,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'LESSON & SERVICES',
            style: AppTextStyles.headingMedium.copyWith(
              fontSize: 32.sp,
              fontWeight: FontWeight.w900,
            ),
          ),

          // Green accent line
          Container(
            margin: const EdgeInsets.only(top: AppSpacing.md),
            height: 4,
            width: 60,
            decoration: BoxDecoration(
              color: AppColors.brightGreen,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // Lesson cards grid
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = constraints.maxWidth > 1200 ? 4 :
                                   constraints.maxWidth > 800 ? 2 : 1;

              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: AppSpacing.lg,
                crossAxisSpacing: AppSpacing.lg,
                childAspectRatio: crossAxisCount == 4 ? 1.2 : 1.5,
                children: const [
                  LessonCard(
                    imageUrl: AppImages.adultLessonsImage,
                    category: 'ADULT',
                    title: '6-PACK OF LESSONS',
                    subtitle: '',
                  ),
                  LessonCard(
                    imageUrl: AppImages.adultPackageImage,
                    category: 'ADULT',
                    title: '3-PACK OF LESSONS',
                    subtitle: '',
                  ),
                  LessonCard(
                    imageUrl: AppImages.kidsLessonsImage,
                    category: 'KIDS',
                    title: '6-PACK OF LESSONS',
                    subtitle: '',
                  ),
                  LessonCard(
                    imageUrl: AppImages.juniorsLessonsImage,
                    category: 'JUNIORS',
                    title: '6-PACK OF LESSONS',
                    subtitle: '',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBottomImageSection() {
    return Container(
      height: 400.h,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(AppImages.footerGolfCourse),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withOpacity(0.7),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildFooterSection('CUSTOMER SERVICE', [
                    'Help Center',
                    'Contact Us',
                    'Return Policy',
                    'Shipping Info',
                  ]),
                  _buildFooterSection('SERVICES', [
                    'Golf Lessons',
                    'Club Fitting',
                    'Club Repair',
                    'Trade-Ins',
                  ]),
                  _buildFooterSection('COMPANY INFORMATION', [
                    'About Us',
                    'Careers',
                    'Investor Relations',
                    'Press Releases',
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterSection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.buttonText.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Text(
            item,
            style: AppTextStyles.buttonText.copyWith(
              fontSize: 12.sp,
              fontWeight: FontWeight.normal,
            ),
          ),
        )),
      ],
    );
  }
}