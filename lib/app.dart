import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_verse_app/app/modules/home/views/home_view.dart';
import 'package:soul_verse_app/app/routes/app_pages.dart';
import 'package:soul_verse_app/config/app_theme.dart';
import 'package:soul_verse_app/config/awesome_notif.dart';
import 'package:soul_verse_app/config/fcm.dart';
import 'package:soul_verse_app/main.dart';

import 'flavors.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    FCM.initialMessage();
    AwesomeNotif.initialMessage();
    AwesomeNotif.setListener();
    super.initState();
  }

  @override
  Widget build(BuildContext context) => GetMaterialApp(
    navigatorKey: navigateKey,
    title: F.title,
    initialBinding: AppPages.routes.first.binding,
    getPages: AppPages.routes,
    debugShowCheckedModeBanner: false,
    theme: AppTheme.lightTheme,
    home: _flavorBanner(child: const HomeView()),
  );

  Widget _flavorBanner({required Widget child, bool show = true}) => show
      ? Banner(
          location: BannerLocation.topStart,
          message: F.name,
          color: Colors.green.withAlpha(150),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12.0,
            letterSpacing: 1.0,
          ),
          textDirection: TextDirection.ltr,
          child: child,
        )
      : Container(child: child);
}
