import 'package:blitz/components/header_contents/back_top_button.dart';
import 'package:blitz/features/library/pages/podkast/podkast_tap.dart';
import 'package:blitz/features/library/pages/video/video_tap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../components/search_filed.dart';
import 'book/book_tap.dart';

class Library extends StatefulWidget {
  const Library({
    super.key,
    required this.changePage,

    required this.tabController,
  });
  final Function(int index) changePage;

  final TabController tabController;
  @override
  State<Library> createState() => _LibraryState();
}

class _LibraryState extends State<Library> {
  final TextEditingController searchController = TextEditingController();

  void changeText(String text) {
    if (text.isEmpty || text.length == 1) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BackTopButton(
          turnOffPadding: false,
          title: "Kutubxona",
          frontOnTap: () {
            widget.changePage(0);
          },
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(top: 16.h),
          child: SearchFiled(
            onChanged: changeText,
            textEditingController: searchController,
          ),
        ),
        Gap(16.h),
        Expanded(
          child: Column(
            children: [
              // Tab Bar
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                padding: EdgeInsets.all(3.5),
                height: 40.h,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(243, 245, 247, 1),
                  borderRadius: BorderRadius.circular(60.r),
                ),
                child: TabBar(
                  controller: widget.tabController,
                  splashBorderRadius: BorderRadius.circular(60.r),
                  dividerHeight: 0,
                  indicator: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(60.r),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Color.fromRGBO(0, 0, 0, 1),
                  unselectedLabelColor: Color.fromRGBO(170, 170, 170, 1),
                  labelStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  tabs: [
                    Tab(text: "Videolar"),
                    Tab(text: "Kitoblar"),
                    Tab(text: "Podkastlar"),
                  ],
                ),
              ),

              Expanded(
                child: TabBarView(
                  controller: widget.tabController,
                  children: [VideoTap(), BookTap(), PodkastTap()],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
