import 'package:get/get.dart';
import 'package:soul_verse_app/app/modules/overview/controllers/overview_controller.dart';
import 'package:soul_verse_app/app/modules/prayer/controllers/prayer_controller.dart';
import 'package:soul_verse_app/app/modules/settings/controllers/settings_controller.dart';
import 'package:soul_verse_app/app/modules/welfare/controllers/welfare_controller.dart';

import '../controllers/tabs_controller.dart';

class TabsBinding extends Bindings {
  @override
  void dependencies() {
    Get..lazyPut<TabsController>(TabsController.new)
    ..lazyPut<OverviewController>(OverviewController.new)
    ..lazyPut<PrayerController>(PrayerController.new)
    ..lazyPut<WelfareController>(WelfareController.new)
    ..lazyPut<SettingsController>(SettingsController.new);
  }
}
