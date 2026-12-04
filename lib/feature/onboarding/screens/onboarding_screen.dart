import 'package:elbarara/core/injection/injection.dart';
import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/onboarding/widgets/first_onboarding_screen.dart';
import 'package:elbarara/feature/onboarding/widgets/second_onboarding_screen.dart';
import 'package:elbarara/feature/onboarding/widgets/third_onboarding_screen.dart';
import 'package:flutter_gap/flutter_gap.dart';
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

  // بنحفظ إن المستخدم شاف الـ onboarding عشان ميظهرلوش تاني
  Future<void> _finishOnboarding() async {
    await Injection.getIt<UserSettingsService>().setOnboardingSeen();
    if (!mounted) return;
    AppNavigation.pushReplaceMent(context, AppRoutes.layout);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
                    onPressed: _finishOnboarding,
                    child: Text(
                      "تخطي",
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: context.colors.muted,
                      ),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentPage = index;
                    });
                  },
                  // كل صفحة بتترسم بالـ index بتاعها (مش بالصفحة الحالية)
                  // عشان وانت بتسحب تشوف الصفحة اللي جاية صح
                  children: const [
                    FirstOnboardingScreen(),
                    SecondOnboardingScreen(),
                    ThirdOnboardingScreen(),
                  ],
                ),
              ),
              Gap(12),
              SmoothPageIndicator(
                effect: ExpandingDotsEffect(
                  activeDotColor: context.colors.gold,
                  dotHeight: 10,
                  dotWidth: 10,
                  dotColor: Color(0XFFEAE4D8),
                ),
                controller: _pageController,
                count: 3,
                onDotClicked: (index) => _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                ),
              ),
              Gap(20),
              // على التابلت الزرار ميتمطّش على العرض كله
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [
                        context.colors.gold,
                        Color(0XFF2E7D4F),
                        context.colors.primary,
                      ],
                    ),
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      minimumSize: const Size.fromHeight(54),
                      elevation: 0,
                      backgroundColor: Colors.transparent,
                      foregroundColor: context.colors.onCard,
                    ),
                    onPressed: () {
                      currentPage == 2
                          ? _finishOnboarding()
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
