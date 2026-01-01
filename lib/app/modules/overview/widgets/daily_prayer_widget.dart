import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:soul_verse_app/app/routes/app_pages.dart';

class DaylyPrayerWidget extends StatelessWidget {
  const DaylyPrayerWidget({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,

    children: [
      const Text(
        'Prières Quotidiennes',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              Get.toNamed(Routes.MORNING_PRAYER);
            },
            child: Container(
              height: 100,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: CachedNetworkImage(
                        fit: BoxFit.cover,
                        imageUrl:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuDPkrKGFVRv5iJOcHebUPGPmJTkTlKJ14AHB8vBaVMQivvQLLmez2fP68qxRUVPfBAJKQoooTDcnV4NAZmCiaRiqOfdTyjm26LrjvtJP9BbvY2dN3so2bfXoEKDIHxtWfXGrSulAcKMsQ5YXvSrAZjBllGLWACHFR9b3009Ni3zgKB1DDT1m5oqV3nkcxuRMs80TdmRlKnCuLirUbh399cS26J9Z9Pzaft3GNk6q5A8ZHZoWkem5bW_RWAx0Ur-YtxxwdWf4i1bFkdp',
                        placeholder: (context, url) =>
                            const CircularProgressIndicator(),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                      ),
                    ),
                  ),

                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.0),
                        color: Colors.black26,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Spacer(),
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedSun01,
                          size: 28,
                          color: Colors.yellowAccent,
                        ),
                        Text(
                          'Prière du Matin',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            shadows: [
                              Shadow(
                                offset: Offset(1.0, 1.0),
                                blurRadius: 2.0,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          InkWell(
            onTap: () {
              Get.toNamed(Routes.EVENING_PRAYER);
            },
            child: Container(
              height: 100,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: CachedNetworkImage(
                        fit: BoxFit.cover,
                        imageUrl:
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuBkRO0r8o_UlmrDcU53r31xuPlg_ngjpaMj2ciWR5G16T8SH8UekgpZwbS7g_T3YHmTMvcJdJ9vl7Njv1Hu8iq62vpGc35khJj13G5jlEUO_hjF2Z5IJeDDTEyejPK5rERMRmpW69LBizX06Q6SQAqS_BlkYSnsO90KmOIlcUolKdrehiJtF_2Fwa5jZ6kNWzM4P4Elppk_TRI8GkNmsyQmyLbIAflE6GpUzawrPOBywQU2dtzS3lEadr7mJTSVq6HExq1SyUx2Fkzc',
                        placeholder: (context, url) =>
                            const CircularProgressIndicator(),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.error),
                      ),
                    ),
                  ),

                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.0),
                        color: Colors.black26,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Spacer(),
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedMoon02,
                          size: 28,
                          color: Colors.white,
                        ),
                        Text(
                          'Prière du Soir',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            shadows: [
                              Shadow(
                                offset: Offset(1.0, 1.0),
                                blurRadius: 2.0,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ],
  );
}
