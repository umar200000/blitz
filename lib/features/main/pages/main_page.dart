import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../components/book/book_content.dart';
import '../components/header/carousel.dart';
import '../components/header/dot_indicator.dart';
import '../components/header/user_info_box.dart';
import '../components/podkast/podkast_content.dart';
import '../components/service/service_box.dart';
import '../components/video/video_content.dart';
import '../components/vocabulary/progress_percent_Indicator.dart';
import '../components/vocabulary/result_box.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, required this.changePage});
  final Function(int index, {int? tapIndex}) changePage;
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final ScrollController _scrollController = ScrollController();
  bool showShadow = false;
  int currentIndex = 0;
  List<Map<String, String>> carouselContents = [
    {
      "image": "assets/images/banner.png",
      "title": "Jonli efirda bo‘ling!",
      "title2": "Christa Dürscheid",
      "subtitle": "Tilshunos",
      "endtitle": "MASTER-KLASS",
    },
    {
      "image": "assets/images/banner.png",
      "title": "Jonli efirda bo‘ling!",
      "title2": "Christa Dürscheid",
      "subtitle": "Tilshunos",
      "endtitle": "MASTER-KLASS",
    },
    {
      "image": "assets/images/banner.png",
      "title": "Jonli efirda bo‘ling!",
      "title2": "Christa Dürscheid",
      "subtitle": "Tilshunos",
      "endtitle": "MASTER-KLASS",
    },
    {
      "image": "assets/images/banner.png",
      "title": "Jonli efirda bo‘ling!",
      "title2": "Christa Dürscheid",
      "subtitle": "Tilshunos",
      "endtitle": "MASTER-KLASS",
    },
  ];

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.offset > 10.h && !showShadow) {
        setState(() => showShadow = true);
      } else if (_scrollController.offset <= 10.h && showShadow) {
        setState(() => showShadow = false);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(10.h + 48.w + 14.h),
                CarouselSlider(
                  options: CarouselOptions(
                    autoPlayCurve: Curves.linear,
                    autoPlay: true,
                    autoPlayAnimationDuration: Duration(milliseconds: 1300),
                    autoPlayInterval: Duration(seconds: 7),
                    height: 120.h,
                    viewportFraction: 0.92,
                    padEnds: true,
                    initialPage: currentIndex,
                    onPageChanged: (index, reason) {
                      setState(() {
                        currentIndex = index;
                      });
                    },
                  ),
                  items: carouselContents.map((content) {
                    return Carousel(
                      title: content["title"]!,
                      title2: content["title2"]!,
                      subtitle: content['subtitle']!,
                      endTitle: content['endtitle']!,
                      image: content["image"]!,
                    );
                  }).toList(),
                ),
                Gap(12.h),
                DotIndicator(currentIndex: currentIndex),
                Gap(24.h),
                ProgressPercentIndicator(),
                ResultBox(),
                Gap(32.h),
                ServiceBox(),
                Gap(36.h),
                VideoContent(
                  goToVideoTab: (tapIndex) {
                    widget.changePage(1, tapIndex: tapIndex);
                  },
                ),
                Gap(30.h),
                BookContent(
                  goToBookTab: (tapIndex) {
                    widget.changePage(1, tapIndex: tapIndex);
                  },
                ),
                Gap(10.h),
                PodkastContent(
                  goToPodkastTab: (tapIndex) {
                    widget.changePage(1, tapIndex: tapIndex);
                  },
                ),
                Gap(75.h),
              ],
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            height: 48.w + 14.h,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: showShadow
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : [], // shadow yo‘q
            ),
            child: Column(children: [UserInfoBox(), Gap(6.h)]),
          ),
          Positioned(
            top: -10,

            child: Container(
              height: 15,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
