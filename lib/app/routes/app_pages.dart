import 'package:get/get.dart';

import '../modules/dayly_verse_detail/bindings/dayly_verse_detail_binding.dart';
import '../modules/dayly_verse_detail/views/dayly_verse_detail_view.dart';
import '../modules/evening_prayer/bindings/evening_prayer_binding.dart';
import '../modules/evening_prayer/views/evening_prayer_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/morning_prayer/bindings/morning_prayer_binding.dart';
import '../modules/morning_prayer/views/morning_prayer_view.dart';
import '../modules/notification_permission/bindings/notification_permission_binding.dart';
import '../modules/notification_permission/views/notification_permission_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';
import '../modules/overview/bindings/overview_binding.dart';
import '../modules/overview/views/overview_view.dart';
import '../modules/prayer/bindings/prayer_binding.dart';
import '../modules/prayer/views/prayer_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/settings_view.dart';
import '../modules/tabs/bindings/tabs_binding.dart';
import '../modules/tabs/views/tabs_view.dart';
import '../modules/welfare/bindings/welfare_binding.dart';
import '../modules/welfare/views/welfare_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.OVERVIEW,
      page: () => const OverviewView(),
      binding: OverviewBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION_PERMISSION,
      page: () => const NotificationPermissionView(),
      binding: NotificationPermissionBinding(),
    ),
    GetPage(
      name: _Paths.WELFARE,
      page: () => const WelfareView(),
      binding: WelfareBinding(),
    ),
    GetPage(
      name: _Paths.PRAYER,
      page: () => const PrayerView(),
      binding: PrayerBinding(),
    ),
    GetPage(
      name: _Paths.TABS,
      page: () => const TabsView(),
      binding: TabsBinding(),
    ),
    GetPage(
      name: _Paths.DAYLY_VERSE_DETAIL,
      page: () => const DaylyVerseDetailView(),
      binding: DaylyVerseDetailBinding(),
    ),
    GetPage(
      name: _Paths.MORNING_PRAYER,
      page: () => const MorningPrayerView(),
      binding: MorningPrayerBinding(),
    ),
    GetPage(
      name: _Paths.EVENING_PRAYER,
      page: () => const EveningPrayerView(),
      binding: EveningPrayerBinding(),
    ),
  ];
}
