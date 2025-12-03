import 'package:blitz/config/navigators/push_named_navigator.dart';
import 'package:blitz/features/main/components/book/book_content.dart';
import 'package:blitz/router/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class BookTap extends StatelessWidget {
  const BookTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(6.h),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Gap(18.h),
                BookContent(
                  title: "Beginner",
                  changeAll: true,
                  goToBookPage: () {
                    pushNamed(context, RoutesName.booksPage);
                  },
                ),
                BookContent(
                  title: "Elementary",
                  changeAll: true,
                  goToBookPage: () {
                    pushNamed(context, RoutesName.booksPage);
                  },
                ),
                BookContent(
                  title: "Pre-Intermediate",
                  changeAll: true,
                  goToBookPage: () {
                    pushNamed(context, RoutesName.booksPage);
                  },
                ),
                BookContent(
                  title: "Intermediate",
                  changeAll: true,
                  goToBookPage: () {
                    pushNamed(context, RoutesName.booksPage);
                  },
                ),
                Gap(74.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
