import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../components/header_contents/back_top_button.dart';
import '../../../../components/modal_sheets/audio_play_modal_sheet.dart';
import '../../components/podkast_list_view.dart';
import '../../components/search_filed.dart';

class PodkastsPage extends StatefulWidget {
  const PodkastsPage({super.key});

  @override
  State<PodkastsPage> createState() => _PodkastsPageState();
}

class _PodkastsPageState extends State<PodkastsPage> {
  final TextEditingController searchController = TextEditingController();
  int playIndex = -1;

  void playPodkast(int index) {
    if (playIndex == index) {
      playIndex = -1;
    } else {
      playIndex = index;
    }
    setState(() {});
  }

  void changeText(String text) {
    if (text.isEmpty || text.length == 1) {
      setState(() {});
    }
  }

  void showAudio(BuildContext context) {
    showModalBottomSheet(
      context: context,
      barrierColor: Color.fromRGBO(0, 0, 0, 0.3),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return AudioPlayModalSheet();
      },
    );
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
              BackTopButton(title: "Podkastlar", subtitle: "Beginner"),
              Gap(16.h),
              SearchFiled(
                onChanged: changeText,
                textEditingController: searchController,
              ),
              Gap(10.h),
              Expanded(
                child: PodkastListView(
                  playPodkast: playPodkast,
                  playIndex: playIndex,
                  showAudio: showAudio,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
