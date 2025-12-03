import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../components/header_contents/back_top_button.dart';
import '../../components/search_filed.dart';

class VideosPage extends StatefulWidget {
  const VideosPage({super.key});

  @override
  State<VideosPage> createState() => _VideosPageState();
}

class _VideosPageState extends State<VideosPage> {
  final TextEditingController searchController = TextEditingController();
  void changeText(String text) {
    if (text.isEmpty || text.length == 1) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              BackTopButton(title: "Videolar", subtitle: "Beginner"),
              Gap(16.h),
              SearchFiled(
                onChanged: changeText,
                textEditingController: searchController,
              ),
              Gap(16.h),
            ],
          ),
        ),
      ),
    );
  }
}
