import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:soul_verse_app/app/modules/overview/controllers/overview_controller.dart';

class OverviewLeading extends StatelessWidget {
  const OverviewLeading({required this.controller, super.key});

  final OverviewController controller;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: <Widget>[
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            "AUJOURD'HUI ",
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          Obx(
            () => Text(
              controller.currentDate.value,
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),

      const Row(
        children: <Widget>[
          HugeIcon(icon: HugeIcons.strokeRoundedGift, size: 28),
        ],
      ),
    ],
  );
}
