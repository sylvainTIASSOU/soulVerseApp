import 'package:get/get.dart';

import '../controllers/evening_prayer_controller.dart';

class EveningPrayerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EveningPrayerController>(
      () => EveningPrayerController(),
    );
  }
}
