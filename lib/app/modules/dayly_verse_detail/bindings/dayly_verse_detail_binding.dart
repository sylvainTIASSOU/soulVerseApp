import 'package:get/get.dart';

import '../controllers/dayly_verse_detail_controller.dart';

class DaylyVerseDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DaylyVerseDetailController>(
      () => DaylyVerseDetailController(),
    );
  }
}
