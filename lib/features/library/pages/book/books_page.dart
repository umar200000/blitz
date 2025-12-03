import 'package:blitz/components/header_contents/back_top_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../components/book_grid_view.dart';
import '../../components/search_filed.dart';

class BooksPage extends StatefulWidget {
  const BooksPage({super.key});

  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage> {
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
              BackTopButton(title: "Kutubxona", subtitle: "Beginner"),
              Gap(16.h),
              SearchFiled(
                onChanged: changeText,
                textEditingController: searchController,
              ),
              Gap(14.h),
              Expanded(child: BookGridView()),
            ],
          ),
        ),
      ),
    );
  }
}
