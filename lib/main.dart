import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';
import 'package:soul_verse_app/config/awesome_notif.dart';
import 'package:soul_verse_app/config/fcm.dart';
import 'package:soul_verse_app/firebase_options.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'app.dart';
import 'flavors.dart';

final navigateKey = GlobalKey<NavigatorState>();
Future<void> main() async {
  F.appFlavor = Flavor.values.firstWhere(
    (element) => element.name == appFlavor,
  );
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  TalkerFlutter.init();
  await dotenv.load();
  await GetStorage.init();

  await AwesomeNotif.init();
  await FCM.init();

  runApp(const App());
}
