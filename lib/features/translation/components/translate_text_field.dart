import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class TranslateTextField extends StatelessWidget {
  const TranslateTextField({
    super.key,
    required this.textEditingController,
    this.readOnly = false,
    this.copyWord,
    this.deleteWord,
    this.voice,
    this.hintText,
    this.onChange,
  });
  final TextEditingController textEditingController;
  final Function()? voice;
  final Function()? deleteWord;
  final Function(String text)? copyWord;
  final Function(String text)? onChange;
  final String? hintText;
  final bool readOnly;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: Color.fromRGBO(248, 249, 250, 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16),
              Expanded(
                child: TextFormField(
                  onChanged: onChange,
                  onTapOutside: (_) {
                    FocusScope.of(context).unfocus();
                  },
                  readOnly: readOnly,
                  controller: textEditingController,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color.fromRGBO(0, 0, 0, 1),
                  ),
                  maxLines: 4,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.zero,
                    fillColor: Color.fromRGBO(248, 249, 250, 1),
                    filled: true,
                    hintText: hintText,
                    hintStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(136, 136, 136, 1),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.r),
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                  ),
                ),
              ),
              if (!readOnly && textEditingController.text.isNotEmpty)
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: deleteWord,
                  child: Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: SvgPicture.asset("assets/svg_icons/remove_word.svg"),
                  ),
                ),
            ],
          ),
          Gap(10.h),
          textEditingController.text.isNotEmpty
              ? GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: readOnly
                      ? () {
                          copyWord!(textEditingController.text);
                        }
                      : voice,
                  child: Row(
                    mainAxisAlignment: readOnly
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: !readOnly
                            ? SvgPicture.asset("assets/svg_icons/audio.svg")
                            : SvgPicture.asset("assets/svg_icons/copy.svg"),
                      ),
                    ],
                  ),
                )
              : Gap(24),
        ],
      ),
    );
  }
}
