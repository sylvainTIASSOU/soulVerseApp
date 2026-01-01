import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/prayer_controller.dart';

class PrayerView extends GetView<PrayerController> {
  const PrayerView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PrayerView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'PrayerView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
