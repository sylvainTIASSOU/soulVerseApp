import 'package:get/get.dart';

import '../controllers/morning_prayer_controller.dart';

class MorningPrayerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MorningPrayerController>(
      () => MorningPrayerController(),
    );
  }
}
