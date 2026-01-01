import 'package:get/get.dart';

import '../controllers/welfare_controller.dart';

class WelfareBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WelfareController>(
      () => WelfareController(),
    );
  }
}
