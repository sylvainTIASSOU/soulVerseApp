import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:soul_verse_app/app/modules/overview/controllers/overview_controller.dart';

import '../main.dart';

void _handleReceivedAction(ReceivedAction receivedAction) {
  final payload = receivedAction.payload;
  final buttonKey = receivedAction.buttonKeyPressed;

  print('🔔 Action reçue: $buttonKey');

  // Gérer les actions des boutons
  if (buttonKey == 'SHARE_VERSE') {
    print('💙 Partage du verset demandé');
    // TODO: Implémenter le partage
    // Share.share('${payload?['verse_text']} - ${payload?['verse_reference']}');
    return;
  }

  // Pour OPEN_VERSE ou action par défaut (clic sur la notification)
  String routeName = '/overview';

  // Permettre une route personnalisée si spécifiée
  if (payload != null && payload.containsKey('navigate_to')) {
    routeName = payload['navigate_to']!;
  }

  print('📍 Navigation vers: $routeName');
  navigateKey.currentState?.pushNamed(
    routeName,
    arguments: payload?['arguments'],
  );

  // Recharger le verset du jour dans le OverviewController
  try {
    if (Get.isRegistered<OverviewController>()) {
      final controller = Get.find<OverviewController>();
      controller.fetchDaylyVerse();
      print('🔄 Rechargement du verset du jour déclenché');
    }
  } catch (e) {
    print('⚠️ Erreur lors du rechargement du verset: $e');
  }
}

class AwesomeNotif {
  static final _notifPlugin = AwesomeNotifications();

  static Future<void> init() async {
    final isAllowed = await _notifPlugin.isNotificationAllowed();
    print('🔔 Permissions AwesomeNotifications: $isAllowed');

    if (!isAllowed) {
      print('⚠️ Demande des permissions AwesomeNotifications...');
      final granted = await _notifPlugin.requestPermissionToSendNotifications();
      print('📋 Permissions accordées: $granted');

      if (!granted) {
        print(
          '❌ Permissions refusées - les notifications ne fonctionneront pas',
        );
        return;
      }
    }
    await _notifPlugin.initialize(
      // Utiliser null pour l'icône par défaut de l'app
      null,
      [
        NotificationChannel(
          channelGroupKey: 'verse_channel_group',
          channelKey: 'daily_verse_channel',
          channelName: '📖 Versets Quotidiens',
          channelDescription:
              'Recevez un verset inspirant chaque jour avec une présentation magnifique',
          defaultColor: const Color(0xFF9D50DD), // Violet principal
          ledColor: const Color(0xFF9D50DD), // LED violette
          importance:
              NotificationImportance.Max, // Haute priorité pour banniere
          playSound: true,
          enableVibration: true,
          enableLights: true,
          channelShowBadge: true,
          onlyAlertOnce: false,
          criticalAlerts: true, // Alertes critiques pour forcer l'affichage
          defaultRingtoneType: DefaultRingtoneType.Notification,
          // soundSource: 'resource://raw/notification_sound', // Son personnalisé (à ajouter)
        ),
      ],
      // Channel groups are only visual and are not required
      channelGroups: [
        NotificationChannelGroup(
          channelGroupKey: 'verse_channel_group',
          channelGroupName: 'Versets',
        ),
      ],
      debug: true,
    );
  }

  static Future<void> initialMessage() async {
    await _notifPlugin.getInitialNotificationAction();
  }

  static Future<void> setListener() async {
    await _notifPlugin.setListeners(
      onActionReceivedMethod: NotificationController.onActionReceivedMethod,
      onDismissActionReceivedMethod:
          NotificationController.onDismissActionReceivedMethod,
      onNotificationCreatedMethod:
          NotificationController.onNotificationCreatedMethod,
      onNotificationDisplayedMethod:
          NotificationController.onNotificationDisplayedMethod,
    );
  }

  static Future<bool> showNotif({
    int id = 0,
    String channelKey = 'daily_verse_channel',
    String? title,
    String? body,
    String? imageUrl,
    Map<String, String?>? payload,
  }) async {
    print('🔔 AwesomeNotif.showNotif appelé');
    print('   ID: $id');
    print('   Title: $title');
    print('   Body: $body');
    print('   Image: $imageUrl');
    print('   Channel: $channelKey');

    if (title == null || body == null) {
      print('❌ Titre ou body null - notification annulée');
      return false;
    }

    // Ajouter la route par défaut au payload si non spécifiée
    final finalPayload = payload ?? {};
    if (!finalPayload.containsKey('navigate_to')) {
      finalPayload['navigate_to'] = '/overview';
    }

    try {
      final created = await _notifPlugin.createNotification(
        content: NotificationContent(
          id: id,
          channelKey: channelKey,
          // Design moderne avec emoji
          title: '📖 $title',
          body: body,
          summary: 'Verset du jour', // Résumé en bas
          payload: finalPayload,

          // Layout et visuels
          notificationLayout: imageUrl != null
              ? NotificationLayout.BigPicture
              : NotificationLayout.BigText,
          bigPicture: imageUrl, // Grande image
          largeIcon:
              imageUrl ?? 'asset://assets/logos/launch.png', // Icône ou image
          // Couleurs et style moderne
          color: const Color(0xFF9D50DD), // Violet principal
          backgroundColor: const Color(
            0xFF1A1A2E,
          ), // Fond sombre légèrement coloré
          // Configuration heads-up
          wakeUpScreen: true,
          fullScreenIntent: true,
          criticalAlert: true,

          // Catégorie et comportement
          category: NotificationCategory.Social,

          // Icône avec badge personnalisé
          badge: 1,
          ticker: 'Nouveau verset disponible 🌟',

          // Style visuel avancé
          roundedLargeIcon: true, // Icône arrondie
          roundedBigPicture: true, // Image arrondie
        ),
        actionButtons: [
          // Bouton principal avec style moderne
          NotificationActionButton(
            key: 'OPEN_VERSE',
            label: '👁️ Lire le verset',
            color: const Color(0xFF9D50DD),
            showInCompactView: true,
          ),
          // Bouton secondaire
          NotificationActionButton(
            key: 'SHARE_VERSE',
            label: '💙 Partager',
            color: const Color(0xFF4A90E2),
            autoDismissible: false,
            showInCompactView: true,
          ),
        ],
      );

      if (created) {
        print('✅ Notification créée avec succès');
      } else {
        print('❌ Échec de création de la notification');
      }

      return created;
    } catch (e) {
      print('❌ Erreur lors de la création de la notification: $e');
      return false;
    }
  }

  static Future<void> cancelNotif() async {
    await _notifPlugin.cancelAll();
  }
}

class NotificationController {
  /// Use this method to detect when a new notification or a schedule is created
  @pragma('vm:entry-point')
  static Future<void> onNotificationCreatedMethod(
    ReceivedNotification receivedNotification,
  ) async {
    // Your code goes here
  }

  /// Use this method to detect every time that a new notification is displayed
  @pragma('vm:entry-point')
  static Future<void> onNotificationDisplayedMethod(
    ReceivedNotification receivedNotification,
  ) async {
    // Your code goes here
  }

  /// Use this method to detect if the user dismissed a notification
  @pragma('vm:entry-point')
  static Future<void> onDismissActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    // Your code goes here
  }

  /// Use this method to detect when the user taps on a notification or action button
  @pragma('vm:entry-point')
  static Future<void> onActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    _handleReceivedAction(receivedAction);
  }
}
