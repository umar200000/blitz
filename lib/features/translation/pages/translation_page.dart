import 'package:blitz/config/navigators/push_named_navigator.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../components/header_contents/back_top_button.dart';
import '../components/language_swap_widget.dart';
import '../components/translate_text_field.dart';

class TranslationPage extends StatefulWidget {
  const TranslationPage({super.key});

  @override
  State<TranslationPage> createState() => _TranslationPageState();
}

class _TranslationPageState extends State<TranslationPage>
    with SingleTickerProviderStateMixin {
  bool swapped = false;
  int languageIndex = 0; // 0 german language   1 uzbek language
  late AnimationController _controller;
  final TextEditingController germanController = TextEditingController();
  final TextEditingController uzbekController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void swapLanguages() {
    setState(() => swapped = !swapped);
    _controller.forward(from: 0);
    languageIndex = languageIndex == 0 ? 1 : 0;
  }

  void removeWords() {
    setState(() {
      uzbekController.clear();
      germanController.clear();
    });
  }

  void voiceWord() {
    if (languageIndex == 0) {
      print("voice: German");
    } else {
      print("voice: Uzbek");
    }
    print("languageIndex: $languageIndex");
  }

  void copyWord(String text) {
    Clipboard.setData(ClipboardData(text: text));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        content: Text("Copy qilindi!"),
        duration: Duration(seconds: 2),
        behavior:
            SnackBarBehavior.floating, // floating bo‘lsa ekranning pastida
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      ),
    );
  }

  void onChange(String text) {
    if (languageIndex == 0) {
      uzbekController.text = text.split("").reversed.join();
    } else {
      germanController.text = text.split("").reversed.join();
    }
    setState(() {});
  }

  Widget textRich({required String word, required String example}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text.rich(
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color.fromRGBO(0, 0, 0, 1),
        ),
        TextSpan(
          children: [
            TextSpan(
              text: word,
              style: TextStyle(color: Color.fromRGBO(37, 41, 216, 1)),
            ),
            TextSpan(text: example),
          ],
        ),
      ),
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
              BackTopButton(
                title: "Tarjimon",
                endIcon: "assets/svg_icons/history_language.svg",
                endOnTap: () {
                  pushNamed(context, RoutesName.historyTranslationPage);
                },
              ),
              Gap(16.h),

              /// 🎉 Stateless widgetga state-ni uzatyapmiz
              LanguageSwapWidget(swapped: swapped, onSwap: swapLanguages),
              Gap(6.h),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(top: 10.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TranslateTextField(
                        onChange: onChange,
                        deleteWord: removeWords,
                        voice: voiceWord,
                        textEditingController: languageIndex == 0
                            ? germanController
                            : uzbekController,
                        hintText: "Schreiben Sie Ihren Text",
                      ),
                      SizedBox(height: 8.h),
                      if (germanController.text.isNotEmpty ||
                          uzbekController.text.isNotEmpty)
                        TranslateTextField(
                          readOnly: true,
                          copyWord: copyWord,
                          textEditingController: languageIndex == 0
                              ? uzbekController
                              : germanController,
                        ),
                      Gap(32.h),
                      if (germanController.text.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Misollar",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: Color.fromRGBO(0, 0, 0, 1),
                              ),
                            ),
                            Gap(16.h),
                            textRich(
                              example: ", wie geht es dir",
                              word: "Hallo",
                            ),
                            textRich(
                              example: "was gibt's Neues?",
                              word: "Hallo",
                            ),
                            textRich(
                              example: "was machen wir heute?",
                              word: "Hallo",
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
