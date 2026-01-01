import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:soul_verse_app/app/modules/onboarding/controllers/onboarding_controller.dart';
import 'package:soul_verse_app/config/app_colors.dart';


class Onboarding2View extends GetView<OnboardingController> {
  const Onboarding2View({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          // Image de fond
          Positioned.fill(
            child: Image.asset('assets/images/onb.png', fit: BoxFit.cover),
          ),
          // Gradient overlay
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: <Color>[
                    AppColors.backgroundLight,
                    AppColors.backgroundLight.withOpacity(0.95),
                    AppColors.backgroundLight.withOpacity(0.6),
                    AppColors.backgroundLight.withOpacity(0.2),
                    Colors.transparent,
                  ],
                  stops: const <double>[0.0, 0.2, 0.35, 0.5, 1.0],
                ),
              ),
            ),
          ),
          // Contenu
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: <Widget>[
                  SizedBox(height: size.height * 0.45),
                  // Titre
                  const Text(
                    'Votre voyage\ncommence ici',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const Gap(16),
                  // Sous-titre
                  Text(
                    'Explorez les Écritures, approfondissez votre foi et vivez une expérience spirituelle enrichissante.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.grey[600],
                    ),
                  ),
                  const Spacer(),
                  // Bouton principal
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: controller.goToNotificationPermission,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedStars,
                            color: Colors.white,
                            size: 22,
                          ),
                          Gap(10),
                          Text(
                            "Commencer l'aventure",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(12),
                  // Bouton retour
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton(
                      onPressed: controller.previousPage,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: BorderSide(
                          color: AppColors.primary.withOpacity(0.3),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedArrowLeft01,
                            color: AppColors.primary,
                            size: 20,
                          ),
                          Gap(8),
                          Text(
                            'Retour',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
