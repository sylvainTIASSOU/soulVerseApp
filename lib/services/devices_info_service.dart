import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

class DevicesInfoService {
  static final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  /// Récupère toutes les informations du device
  static Future<Map<String, String>> getDeviceInfo() async {
    try {
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();

      if (Platform.isAndroid) {
        final AndroidDeviceInfo androidInfo = await _deviceInfo.androidInfo;
        return <String, String>{
          'phone_model': androidInfo.model,
          'phone_os': 'Android',
          'phone_os_version': androidInfo.version.release,
          'app_version': packageInfo.version,
          'phone_mark': androidInfo.brand,
        };
      } else if (Platform.isIOS) {
        final IosDeviceInfo iosInfo = await _deviceInfo.iosInfo;
        return <String, String>{
          'phone_model': iosInfo.model,
          'phone_os': 'iOS',
          'phone_os_version': iosInfo.systemVersion,
          'app_version': packageInfo.version,
          'phone_mark': 'Apple',
        };
      } else {
        // Pour d'autres plateformes (Web, Desktop)
        return <String, String>{
          'phone_model': 'Unknown',
          'phone_os': Platform.operatingSystem,
          'phone_os_version': Platform.operatingSystemVersion,
          'app_version': packageInfo.version,
          'phone_mark': 'Unknown',
        };
      }
    } on Exception {
      // Valeurs par défaut en cas d'erreur
      return <String, String>{
        'phone_model': 'Unknown',
        'phone_os': 'Unknown',
        'phone_os_version': 'Unknown',
        'app_version': 'Unknown',
        'phone_mark': 'Unknown',
      };
    }
  }

  /// Récupère juste la version de l'app
  static Future<String> getAppVersion() async {
    try {
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();
      return packageInfo.version;
    } on Exception {
      return 'Unknown';
    }
  }

  /// Récupère le modèle du téléphone
  static Future<String> getPhoneModel() async {
    try {
      if (Platform.isAndroid) {
        final AndroidDeviceInfo androidInfo = await _deviceInfo.androidInfo;
        return androidInfo.model;
      } else if (Platform.isIOS) {
        final IosDeviceInfo iosInfo = await _deviceInfo.iosInfo;
        return iosInfo.model;
      }
      return 'Unknown';
    } on Exception {
      return 'Unknown';
    }
  }

  /// Récupère la marque du téléphone
  static Future<String> getPhoneMark() async {
    try {
      if (Platform.isAndroid) {
        final AndroidDeviceInfo androidInfo = await _deviceInfo.androidInfo;
        return androidInfo.brand;
      } else if (Platform.isIOS) {
        return 'Apple';
      }
      return 'Unknown';
    } on Exception {
      return 'Unknown';
    }
  }
}
