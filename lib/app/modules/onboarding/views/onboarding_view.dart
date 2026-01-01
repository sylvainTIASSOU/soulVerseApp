import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:soul_verse_app/app/modules/onboarding/views/onboarding1_view.dart';
import 'package:soul_verse_app/app/modules/onboarding/views/onboarding2_view.dart';
import 'package:soul_verse_app/config/app_colors.dart';


import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    // Set transparent status bar
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: <Widget>[
          // PageView with gesture detection
          GestureDetector(
            onLongPress: controller.stopAutoScroll,
            onLongPressEnd: (_) => controller.startAutoScroll(),
            child: PageView(
              controller: controller.pageController,
              onPageChanged: controller.onPageChanged,
              physics: const BouncingScrollPhysics(),
              children: const <Widget>[Onboarding1View(), Onboarding2View()],
            ),
          ),
          // Page indicators
          Positioned(
            bottom: 200,
            left: 0,
            right: 0,
            child: Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List<Widget>.generate(
                  controller.totalPages,
                  (int index) => _PageIndicator(
                    isActive: controller.currentPage.value == index,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
    margin: const EdgeInsets.symmetric(horizontal: 4),
    width: isActive ? 32 : 8,
    height: 8,
    decoration: BoxDecoration(
      color: isActive ? AppColors.primary : Colors.grey.withOpacity(0.4),
      borderRadius: BorderRadius.circular(4),
    ),
  );
}
