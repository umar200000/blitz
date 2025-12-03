import 'package:blitz/components/header_contents/back_top_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../components/chat_text_field.dart';

class ChatPlacePage extends StatefulWidget {
  const ChatPlacePage({super.key, required this.helperRole});
  final String helperRole;
  @override
  State<ChatPlacePage> createState() => _ChatPlacePageState();
}

class _ChatPlacePageState extends State<ChatPlacePage> {
  final TextEditingController chatController = TextEditingController();

  void onChange(String message) {
    if (message.length == 1 || message.isEmpty) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                top: 0,
                child: Column(
                  children: [
                    BackTopButton(
                      turnOffPadding: false,
                      title: widget.helperRole,
                      subtitle: "Offline",
                    ),
                    Divider(
                      height: 0,
                      color: Color.fromRGBO(170, 170, 170, 0.3),
                      thickness: 0.3,
                    ),
                    Spacer(),
                    ChatTextField(
                      textEditingController: chatController,
                      onChange: onChange,
                    ),
                    if (MediaQuery.of(context).viewInsets.bottom < 100)
                      Gap(15.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
