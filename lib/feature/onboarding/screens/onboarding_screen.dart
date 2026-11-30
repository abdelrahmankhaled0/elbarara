import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/onboarding/widgets/first_onboarding_screen.dart';
import 'package:elbarara/feature/onboarding/widgets/second_onboarding_screen.dart';
import 'package:elbarara/feature/onboarding/widgets/third_onboarding_screen.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          currentPage != 2
              ? Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      elevation: 0,
                      overlayColor: Colors.transparent,
                    ),
                    onPressed: () {
                      AppNavigation.pushReplaceMent(context, AppRoutes.layout);
                    },
                    child: Text(
                      "تخطي",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.lightColorLight,
                      ),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0).r,
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return currentPage == 0
                        ? FirstOnboardingScreen()
                        : currentPage == 1
                        ? SecondOnboardingScreen()
                        : currentPage == 2
                        ? ThirdOnboardingScreen()
                        : null;
                  },
                ),
              ),

              SmoothPageIndicator(
                effect: ExpandingDotsEffect(
                  activeDotColor: AppColors.goldColorLight,
                  dotHeight: 10,

                  dotWidth: 10,
                  dotColor: Color(0XFFEAE4D8),
                ),
                controller: _pageController,
                count: 3,
                onDotClicked: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
              ),
              Gap(40.h),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      AppColors.goldColorLight,
                      Color(0XFF2E7D4F),
                      AppColors.primaryColorLight,
                    ],
                  ),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    fixedSize: Size(MediaQuery.widthOf(context), 54),
                    elevation: 0,
                    backgroundColor: Colors.transparent,
                    foregroundColor: AppColors.bgColorLight,
                  ),
                  onPressed: () {
                    currentPage == 2
                        ? AppNavigation.pushReplaceMent(
                            context,
                            AppRoutes.layout,
                          )
                        : _pageController.nextPage(
                            duration: Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                  },
                  child: Text(
                    currentPage != 2 ? "التالي" : "ابدأ الآن",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
