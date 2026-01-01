import 'package:get/get.dart';
import 'package:soul_verse_app/app/routes/app_pages.dart';
import 'package:soul_verse_app/core/utils/utilitaire.dart';

class HomeController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    navigateAfterDelay();
  }

  //  function to navigate after some delay
  Future<void> navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 3));
    // Navigate to another page, e.g., LoginPage
    if (!Utilitaires.isVisitedOnboarding()) {
      await Get.offNamed<void>(Routes.ONBOARDING);
    } else {
      await Get.offNamed<void>(Routes.TABS);
    }
  }
}
