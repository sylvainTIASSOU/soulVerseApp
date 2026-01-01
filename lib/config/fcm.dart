import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:soul_verse_app/config/awesome_notif.dart';
import 'package:soul_verse_app/main.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  log('🌙 Message reçu en background - ID: ${message.messageId}');
  _showCustomNotif(message);
}

void _handleMessage(RemoteMessage message) {
  final Map data = message.data;

  // Par défaut, naviguer vers /overview pour les versets
  String routeName = '/overview';
  if (data.containsKey('navigate_to')) {
    routeName = data['navigate_to'];
  }

  log('📍 Navigation vers: $routeName depuis notification');
  navigateKey.currentState?.pushNamed(routeName);
}

void _showCustomNotif(RemoteMessage message) {
  log(
    "📬 Tentative d'affichage de notification - messageId: ${message.messageId}",
  );

  String? title;
  String? body;
  String? imageUrl;

  // Priorité 1: notification native de Firebase
  if (message.notification != null) {
    title = message.notification!.title;
    body = message.notification!.body;
    // Extraire l'image depuis la notification Android
    imageUrl = message.notification!.android?.imageUrl;
    log('✅ Notification native trouvée - Title: $title, Body: $body');
    if (imageUrl != null) {
      log('🖼️ Image trouvée: $imageUrl');
    }
  }
  // Priorité 2: données personnalisées
  else if (message.data.containsKey('notif_title')) {
    title = message.data['notif_title'];
    body = message.data['notif_body'];
    log('✅ Notification data trouvée - Title: $title, Body: $body');
  } else {
    log('❌ Aucun titre de notification trouvé dans le message');
    log('Message data: ${message.data}');
    return;
  }

  // Chercher l'image dans les data aussi
  if (imageUrl == null && message.data.containsKey('image')) {
    imageUrl = message.data['image'];
    log('🖼️ Image trouvée dans data: $imageUrl');
  }
  if (imageUrl == null && message.data.containsKey('image_url')) {
    imageUrl = message.data['image_url'];
    log('🖼️ Image trouvée dans data (image_url): $imageUrl');
  }

  if (title == null || body == null) {
    log("❌ Titre ou body null - impossible d'afficher la notification");
    return;
  }

  AwesomeNotif.showNotif(
    id: message.hashCode,
    title: title,
    body: body,
    imageUrl: imageUrl,
    payload: Map.from(message.data),
  );
  log('✅ Notification envoyée à AwesomeNotifications');
}

class FCM {
  static Future<void> init() async {
    await FirebaseMessaging.instance.setAutoInitEnabled(true);

    // Demander les permissions de notification
    final settings = await FirebaseMessaging.instance.requestPermission();
    log('🔔 Statut des permissions FCM: ${settings.authorizationStatus}');

    if (settings.authorizationStatus == AuthorizationStatus.denied) {
      log("❌ Permissions de notification refusées par l'utilisateur");
      return;
    }

    if (Platform.isIOS) {
      // For apple platforms, ensure the APNS token is available before making any FCM plugin API calls
      final apnsToken = await FirebaseMessaging.instance.getAPNSToken();
      if (apnsToken != null) {
        // APNS token is available, make FCM plugin API requests...
      }
    }

    _foregroundHandler();
    _backgroundHandler();
    _listenOpenNotif();
  }

  static void _foregroundHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log('📱 Message reçu en foreground - ID: ${message.messageId}');
      log('Notification: ${message.notification?.toMap()}');
      log('Data: ${message.data}');
      _showCustomNotif(message);
    });
  }

  static void _backgroundHandler() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static Future<void> initialMessage() async {
    final RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();

    if (initialMessage != null) {
      _handleMessage(initialMessage);
    }
  }

  static Future<String?> getToken() async {
    final token = await FirebaseMessaging.instance.getToken();
    log('FCM Token=====: $token');
    return token;
  }

  static void _listenOpenNotif() {
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  }
}
