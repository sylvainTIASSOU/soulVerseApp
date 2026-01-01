import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:soul_verse_app/config/app_colors.dart';

import '../controllers/notification_permission_controller.dart';

class NotificationPermissionView
    extends GetView<NotificationPermissionController> {
  const NotificationPermissionView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: <Widget>[
            const Spacer(flex: 2),
            // Icône animée avec cercles décoratifs
            Stack(
              alignment: Alignment.center,
              children: <Widget>[
                // Cercles décoratifs en arrière-plan
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withAlpha(13),
                  ),
                ),
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withAlpha(25),
                  ),
                ),
                // Icône principale
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: AppColors.primary.withAlpha(51),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const HugeIcon(
                    icon: HugeIcons.strokeRoundedNotification03,
                    color: AppColors.primary,
                    size: 64,
                  ),
                ),
              ],
            ),
            const Spacer(),
            // Titre
            const Text(
              'Restez connecté à\nvotre spiritualité',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                height: 1.2,
                letterSpacing: -0.5,
              ),
            ),
            const Gap(16),
            // Sous-titre
            Text(
              'Recevez des rappels personnalisés pour nourrir votre foi au quotidien.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
            const Gap(32),
            // Features cards
            const _FeatureCard(
              icon: HugeIcons.strokeRoundedSun03,
              title: 'Verset du jour',
              subtitle: 'Une inspiration biblique chaque matin',
              gradientColors: <Color>[Color(0xFFFFB347), Color(0xFFFFCC33)],
            ),
            const Gap(12),
            const _FeatureCard(
              icon: HugeIcons.strokeRoundedMoon02,
              title: 'Prières du soir',
              subtitle: 'Des rappels pour vos moments de calme',
              gradientColors: <Color>[Color(0xFF667EEA), Color(0xFF764BA2)],
            ),
            // const Gap(12),
            // const _FeatureCard(
            //   icon: HugeIcons.strokeRoundedCalendar03,
            //   title: 'Plans de lecture',
            //   subtitle: 'Suivez votre progression spirituelle',
            //   gradientColors: <Color>[Color(0xFF11998E), Color(0xFF38EF7D)],
            // ),
            const Spacer(flex: 2),
            // Boutons
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: controller.requestNotificationPermission,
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
                      icon: HugeIcons.strokeRoundedNotificationSquare,
                      color: Colors.white,
                      size: 22,
                    ),
                    Gap(10),
                    Text(
                      'Activer les notifications',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Gap(12),
            TextButton(
              onPressed: controller.requestNotificationPermission,
              child: Text(
                'Peut-être plus tard',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Gap(24),
          ],
        ),
      ),
    ),
  );
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.gradientColors,
  });

  final List<List<dynamic>> icon;
  final String title;
  final String subtitle;
  final List<Color> gradientColors;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.grey[50],
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.withOpacity(0.1)),
    ),
    child: Row(
      children: <Widget>[
        // Icône avec gradient
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: HugeIcon(icon: icon, color: Colors.white),
        ),
        const Gap(16),
        // Textes
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Gap(2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 13, color: Colors.grey[500]),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
