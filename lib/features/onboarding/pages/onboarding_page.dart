import 'dart:async';

import 'package:blitz/config/navigators/push_named_navigator.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../components/page_view_content.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final pageDelayDuration = Duration(seconds: 5);
  final PageController pageController = PageController();
  Timer? pageDelayTimer;
  int pageIndex = 0;
  int startValueIdx = -1;
  changePageIndex(int value) {
    setState(() {
      pageIndex = value;
      Future.delayed(Duration(milliseconds: 500), () {
        setState(() {
          startValueIdx = value;
        });
      });
    });
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      setState(() {
        startValueIdx = 0;
      });
      pageDelayTimer?.cancel();
      pageDelayTimer = Timer(pageDelayDuration, () {
        goNextPage();
      });
    });
  }

  @override
  void dispose() {
    pageDelayTimer?.cancel();
    super.dispose();
  }

  final List<Color> colors = [
    Color.fromRGBO(3, 137, 255, 1),
    Color.fromRGBO(13, 211, 255, 1),
    Color.fromRGBO(255, 124, 48, 1),
    Color.fromRGBO(255, 187, 0, 1),
    Color.fromRGBO(255, 166, 0, 1),
    Color.fromRGBO(37, 41, 216, 1),
  ];

  void goNextPage() {
    pageDelayTimer?.cancel();
    if (pageIndex < 5) {
      pageController.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.ease,
      );
      Future.delayed(Duration(milliseconds: 500), () {
        pageDelayTimer = Timer(pageDelayDuration, () {
          goNextPage();
        });
      });
    }
  }

  Widget indicatorBox({required int index}) {
    return Padding(
      padding: EdgeInsets.only(right: 4.w),
      child: Stack(
        children: [
          AnimatedContainer(
            width: pageIndex == index ? 24 : 12,
            height: 12,
            decoration: BoxDecoration(
              color: Color.fromRGBO(255, 255, 255, 0.3),
              borderRadius: BorderRadius.circular(pageIndex == index ? 12 : 6),
            ),
            duration: Duration(milliseconds: 300),
          ),
          Positioned(
            top: 0,
            right: 0,
            bottom: 0,
            left: 0,
            child: Opacity(
              opacity: pageIndex == index ? 1 : 0,
              child: Container(
                alignment: Alignment.centerLeft,
                constraints: BoxConstraints(minWidth: 0, maxWidth: 24),
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AnimatedContainer(
                  width: startValueIdx == index ? 24 : 0,
                  height: 12,
                  color: Colors.white,
                  duration: pageDelayDuration,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: Duration(milliseconds: 500), // Animatsiya tezligi
        curve: Curves.easeInOut, // Animatsiya turi
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(color: colors[pageIndex]),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 100.h,
              right: 0,
              bottom: 0,
              child: Opacity(
                opacity: 0.8,
                child: Image.asset(
                  "assets/images/background.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Gap(20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      children: [
                        for (int i = 0; i < 6; i++) indicatorBox(index: i),
                        Spacer(),
                        Text(
                          "Uz",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                            color: Colors.white,
                            letterSpacing: -0.5,
                          ),
                        ),
                        Gap(8.w),
                        SvgPicture.asset("assets/svg_icons/arrow_down.svg"),
                        Gap(24.w),
                        GestureDetector(
                          onTap: () {
                            pageDelayTimer?.cancel();
                            pushNamed(context, RoutesName.onlineOfflineStudent);
                          },
                          child: SvgPicture.asset(
                            "assets/svg_icons/skip_button.svg",
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(40.h),
                  Expanded(
                    child: PageView(
                      physics: NeverScrollableScrollPhysics(),
                      controller: pageController,
                      onPageChanged: (value) {
                        changePageIndex(value);
                      },
                      children: [
                        PageViewContent(
                          onTap: goNextPage,
                          title: "Vazifalarni online bajarish",
                          subtitle:
                              "Sizga kerak bo‘lgan yagona joy — internet va istak",
                          imagePath: 'assets/svg_icons/onboarding_page1.svg',
                          height: 300.h,
                          width: 302.w,
                        ),
                        PageViewContent(
                          onTap: goNextPage,
                          title: "Baholarni kuzatib boring",
                          subtitle:
                              "Har bir natijangizni real vaqt rejimida ko‘rib boring",
                          imagePath: 'assets/svg_icons/onboarding_page2.svg',
                          height: 300.h,
                          width: 299.w,
                        ),
                        PageViewContent(
                          onTap: goNextPage,
                          title: "Ilovadan to’lovlarni amalga oshiring",
                          subtitle:
                              "Bir necha soniyada to‘lov, hech qanday ortiqcha harakatsiz",
                          imagePath: 'assets/svg_icons/onboarding_page3.svg',
                          height: 300.h,
                          width: 257.w,
                        ),
                        PageViewContent(
                          height: 245.h,
                          width: 343.w,
                          onTap: goNextPage,
                          title:
                              "Online kutubxona (podkast, video va kitoblar)",
                          subtitle:
                              "Bilimingizni oshiring-tinglang, tomosha qiling va o‘qing",
                          imagePath: 'assets/svg_icons/onboarding_page4.svg',
                        ),
                        PageViewContent(
                          height: 300.h,
                          width: 315.w,
                          onTap: goNextPage,
                          title: "Qo’shimcha lug’atlar",
                          subtitle:
                              "Bilimingizni oshiring-tinglang, tomosha qiling va o‘qing",
                          imagePath: 'assets/svg_icons/onboarding_page5.svg',
                        ),
                        PageViewContent(
                          height: 212.h,
                          width: 343.w,
                          onTap: () {
                            pushNamed(context, RoutesName.onlineOfflineStudent);
                          },
                          title: "Reytingni kuzatib borish",
                          subtitle:
                              "O‘zingizni sinang, raqobatda oldinda bo‘ling",
                          imagePath: 'assets/svg_icons/onboarding_page6.svg',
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
    );
  }
}
