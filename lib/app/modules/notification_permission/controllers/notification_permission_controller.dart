import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response;
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:soul_verse_app/app/routes/app_pages.dart';
import 'package:soul_verse_app/config/app_colors.dart';
import 'package:soul_verse_app/config/fcm.dart';
import 'package:soul_verse_app/core/constants/storage_constants.dart';
import 'package:soul_verse_app/services/api_service.dart';
import 'package:soul_verse_app/services/devices_info_service.dart';
import 'package:soul_verse_app/services/loader_service.dart';


class NotificationPermissionController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool permissionGranted = false.obs;

  /// Demande la permission de notification
  Future<void> requestNotificationPermission() async {
    isLoading.value = true;

    try {
      // Sur le web, les permissions ne sont pas supportées de la même manière
      if (kIsWeb) {
        _navigateToNextScreen();
        return;
      }

      // Android 13+ (API 33) requiert une permission explicite
      if (Platform.isAndroid) {
        final PermissionStatus status = await Permission.notification.request();
        permissionGranted.value = status.isGranted;

        if (status.isPermanentlyDenied) {
          // L'utilisateur a refusé de manière permanente
          _showSettingsDialog();
          return;
        }
      } else if (Platform.isIOS) {
        final PermissionStatus status = await Permission.notification.request();
        permissionGranted.value = status.isGranted;

        if (status.isPermanentlyDenied) {
          _showSettingsDialog();
          return;
        }
      }
      final Map<String, String> deviceInfo =
          await DevicesInfoService.getDeviceInfo();
      final String? fcmToken = await FCM.getToken();

      // get device data
      final Map<String, String> payload = <String, String>{
        'fcm_token': fcmToken ?? 'string',
        'phone_model': deviceInfo['phone_model'] ?? 'string',
        'phone_os': deviceInfo['phone_os_version'] ?? 'string',
        'app_version': deviceInfo['app_version'] ?? 'string',
        'phone_mark': deviceInfo['phone_mark'] ?? 'string',
      };
      log(
        'Device Info Payload: $payload',
        name: 'NotificationPermissionController',
      );

      LoaderService().showLoader();

      final response = await ApiService().post('users', data: payload);

      if (response.statusCode == 200 || response.statusCode == 201) {
        log(
          'Device registered successfully: ${response.data}',
          name: 'NotificationPermissionController',
        );
        if (response.data != null && response.data['id'] != null) {
          await GetStorage().write(
            StorageConstants.userUUID,
            response.data['id'],
          );
          _navigateToNextScreen();
        }
      } else {
        Get.snackbar(
          'Erreur',
          "Une erreur est survenue lors de l'enregistrement.",
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppColors.alert,
          colorText: Colors.white,
        );
        log(
          'Failed to register device. Status code: ${response.statusCode}',
          name: 'NotificationPermissionController',
        );
      }
    } catch (e) {
      log(
        'Erreur permission notification: $e',
        name: 'NotificationPermissionController',
      );
      Get.snackbar(
        'Erreur',
        "Une erreur est survenue lors de l'enregistrement.",
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.alert,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
      LoaderService().hideLoader();
    }
  }

  /// Passer sans activer les notifications
  void skipNotificationPermission() {
    permissionGranted.value = false;
    _navigateToNextScreen();
  }

  /// Navigation vers l'écran suivant
  void _navigateToNextScreen() {
    GetStorage().write(StorageConstants.onboardingCompleted, true);
    Get
      ..offAllNamed<void>(Routes.TABS)
      // Pour l'instant, on affiche un message de succès
      ..snackbar(
        'Bienvenue !',
        'Configuration terminée. Bonne exploration spirituelle !',
        snackPosition: SnackPosition.TOP,
      );
  }

  /// Affiche un dialogue pour ouvrir les paramètres
  void _showSettingsDialog() {
    Get.defaultDialog<void>(
      title: 'Permission requise',
      middleText:
          'Les notifications sont désactivées. Voulez-vous ouvrir les paramètres pour les activer ?',
      textConfirm: 'Ouvrir les paramètres',
      textCancel: 'Plus tard',
      onConfirm: () async {
        Get.back<void>();
        await openAppSettings();
      },
      onCancel: _navigateToNextScreen,
    );
  }

  /// Vérifie si la permission est déjà accordée
  Future<bool> checkNotificationPermission() async {
    if (kIsWeb) return true;

    final PermissionStatus status = await Permission.notification.status;
    permissionGranted.value = status.isGranted;
    return status.isGranted;
  }
}
