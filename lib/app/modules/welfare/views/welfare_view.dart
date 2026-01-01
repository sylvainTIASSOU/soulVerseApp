import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/welfare_controller.dart';

class WelfareView extends GetView<WelfareController> {
  const WelfareView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WelfareView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'WelfareView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
