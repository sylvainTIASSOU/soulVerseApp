import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:soul_verse_app/config/app_colors.dart';

import '../controllers/home_controller.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin {
  final HomeController controller = Get.put(HomeController());

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color.fromARGB(31, 255, 255, 255),
                        blurRadius: 10,
                        spreadRadius: 5,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Image.asset('assets/logos/logo.png', width: 150),
                ),
                const SizedBox(height: 20),
                const AppNameSplashWidget(),
                const Gap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const SplashDividerWidget(),
                    const Gap(5),
                    Text(
                      'La lumière pour votre chemin',
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey[700],
                      ),
                    ),
                    const Gap(5),
                    const SplashDividerWidget(),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Text(
                'PRÉPARATION DE VOTRE ESPACE...',
                style: TextStyle(fontSize: 15, color: Colors.grey[600]),
              ),
              const Gap(5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50.0),
                child: LinearProgressIndicator(
                  color: Colors.amber,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Text(
                  'Version 1.0.0',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class AppNameSplashWidget extends StatelessWidget {
  const AppNameSplashWidget({super.key});

  @override
  Widget build(BuildContext context) => RichText(
    text: const TextSpan(
      children: <InlineSpan>[
        TextSpan(
          text: 'Soul',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        TextSpan(
          text: 'Verse',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
      ],
    ),
  );
}

class SplashDividerWidget extends StatelessWidget {
  const SplashDividerWidget({super.key, this.reverse = false});

  final bool reverse;

  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 2,
    margin: const EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: reverse
            ? <Color>[AppColors.accent, const Color.fromARGB(255, 207, 167, 23)]
            : <Color>[
                const Color.fromARGB(255, 207, 167, 23),
                AppColors.accent,
              ],
      ),
    ),
  );
}
