import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:soul_verse_app/app/modules/overview/widgets/daily_prayer_widget.dart';
import 'package:soul_verse_app/app/modules/overview/widgets/dayly_verse_widget.dart';
import 'package:soul_verse_app/app/modules/overview/widgets/overview_leading_widget.dart';

import '../controllers/overview_controller.dart';

class OverviewView extends GetView<OverviewController> {
  const OverviewView({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(20),
            child: OverviewLeading(controller: controller),
          ),

          // Display the current date in French format
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.refreshDaylyVerse,
              color: Theme.of(context).primaryColor,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                children: <Widget>[
                  // widget du verset du jour
                  DaylyVersetWidget(controller: controller),

                  // dayly prayer widget placeholder
                  const Gap(24),

                  const DaylyPrayerWidget(),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
