import 'package:blitz/components/header_contents/back_top_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../components/dialogs/delete_words_dialog.dart';
import '../components/history_words.dart';

class HistoryTranslation extends StatefulWidget {
  const HistoryTranslation({super.key});

  @override
  State<HistoryTranslation> createState() => _HistoryTranslationState();
}

class _HistoryTranslationState extends State<HistoryTranslation> {
  void cleanDialog(BuildContext context) {
    showDialog(
      barrierColor: Color.fromRGBO(0, 0, 0, 0.3),
      // anchorPoint: ,
      context: context,
      builder: (context) => DeleteWordsDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            BackTopButton(
              turnOffPadding: false,
              title: "Tarix",
              endOnTap: () {
                cleanDialog(context);
              },
              endIcon: "assets/svg_icons/clean.svg",
            ),
            Gap(6.h),
            HistoryWords(),
            // Expanded(
            //   child: Column(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       SvgPicture.asset("assets/svg_icons/no_word.svg"),
            //       Gap(40.h),
            //       Text(
            //         "Siz hali hech narsa\ntarjima qilmadingiz",
            //         style: TextStyle(
            //           fontWeight: FontWeight.w600,
            //           fontSize: 24,
            //           color: Color.fromRGBO(0, 0, 0, 1),
            //         ),
            //         textAlign: TextAlign.center,
            //       ),
            //       Gap(40.h),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
