import 'package:blitz/config/navigators/push_named_navigator.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../main/components/podkast/podkast_content.dart';

class PodkastTap extends StatelessWidget {
  const PodkastTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(6.h),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Gap(18.h),
                PodkastContent(
                  changeAll: true,
                  title: "Beginner",
                  goToPodkast: () {
                    pushNamed(context, RoutesName.podkastsPage);
                  },
                ),
                PodkastContent(
                  changeAll: true,
                  title: "Elementary",
                  goToPodkast: () {
                    pushNamed(context, RoutesName.podkastsPage);
                  },
                ),
                PodkastContent(
                  changeAll: true,
                  title: "Pre-Intermediate",
                  goToPodkast: () {
                    pushNamed(context, RoutesName.podkastsPage);
                  },
                ),
                PodkastContent(
                  changeAll: true,
                  title: "Intermediate",
                  goToPodkast: () {
                    pushNamed(context, RoutesName.podkastsPage);
                  },
                ),
                Gap(74.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
