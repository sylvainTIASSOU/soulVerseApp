import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_verse_app/app/routes/app_pages.dart';


class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  final RxInt currentPage = 0.obs;
  final int totalPages = 2;
  Timer? _autoScrollTimer;

  @override
  void onInit() {
    super.onInit();
    startAutoScroll();
  }

  @override
  void onClose() {
    stopAutoScroll();
    pageController.dispose();
    super.onClose();
  }

  void startAutoScroll() {
    _autoScrollTimer = Timer.periodic(
      const Duration(seconds: 6),
      (_) => _animateToNextPage(),
    );
  }

  void stopAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = null;
  }

  void _animateToNextPage() {
    if (!pageController.hasClients) return;

    final int nextPage = (currentPage.value + 1) % totalPages;
    pageController.animateToPage(
      nextPage,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < totalPages - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      goToNotificationPermission();
    }
  }

  void previousPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void goToNotificationPermission() {
    stopAutoScroll();
    Get.toNamed<dynamic>(Routes.NOTIFICATION_PERMISSION);
  }

  void skipOnboarding() {
    stopAutoScroll();
    Get.toNamed<dynamic>(Routes.NOTIFICATION_PERMISSION);
  }
}
