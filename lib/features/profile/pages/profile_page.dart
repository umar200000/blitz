import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../components/header_contents/back_top_button.dart';
import '../components/profile_content.dart';
import '../components/user_info_content.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.changePage});
  final Function(int index) changePage;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ScrollController _scrollController = ScrollController();
  bool showShadow = false;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.offset > 5.h && !showShadow) {
        setState(() => showShadow = true);
      } else if (_scrollController.offset <= 5.h && showShadow) {
        setState(() => showShadow = false);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Widget contentBox({required Widget child}) {
    return Container(
      margin: EdgeInsets.only(top: 16.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: const Color.fromRGBO(248, 249, 250, 1),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(top: 65.h),
            controller: _scrollController,
            child: Column(
              children: [
                UserInfoContent(),

                contentBox(
                  child: Column(
                    children: [
                      ProfileContent(
                        title: "Mening o’qituvchilarim",
                        onTap: () {},
                        svg: "assets/svg_icons/teacher.svg",
                      ),
                      ProfileContent(
                        title: "To’lovlarim",
                        onTap: () {},
                        svg: "assets/svg_icons/payment.svg",
                      ),
                      ProfileContent(
                        turnOffBottomPadding: false,
                        title: "Imtixon natijalari va sertifikatlar",
                        onTap: () {},
                        svg: "assets/svg_icons/result_and_certificate.svg",
                      ),
                    ],
                  ),
                ),

                contentBox(
                  child: Column(
                    children: [
                      ProfileContent(
                        title: "Ilova rangi",
                        endTitle: "Auto",
                        onTap: () {},
                        svg: "assets/svg_icons/app_mode.svg",
                      ),
                      ProfileContent(
                        title: "Ilova tili",
                        onTap: () {},
                        svg: "assets/svg_icons/app_language.svg",
                      ),
                      ProfileContent(
                        turnOffBottomPadding: false,
                        title: "Kesh",
                        onTap: () {},
                        svg: "assets/svg_icons/cash.svg",
                      ),
                    ],
                  ),
                ),
                contentBox(
                  child: Column(
                    children: [
                      ProfileContent(
                        title: "Parol",
                        onTap: () {},
                        svg: "assets/svg_icons/password.svg",
                      ),
                      ProfileContent(
                        title: "Yordam markazi",
                        onTap: () {},
                        svg: "assets/svg_icons/help_center.svg",
                      ),
                      ProfileContent(
                        title: "Ommaviy oferta",
                        onTap: () {},
                        svg: "assets/svg_icons/public_offer.svg",
                      ),
                      ProfileContent(
                        title: "FAQs",
                        onTap: () {},
                        svg: "assets/svg_icons/faqs.svg",
                      ),
                      ProfileContent(
                        turnOffBottomPadding: false,
                        title: "Filiallar manzillar",
                        onTap: () {},
                        svg: "assets/svg_icons/branch_address.svg",
                      ),
                    ],
                  ),
                ),
                contentBox(
                  child: Column(
                    children: [
                      ProfileContent(
                        turnOffBottomPadding: false,
                        title: "Akkauntdan chiqish",
                        onTap: () {},
                        svg: "assets/svg_icons/log_out.svg",
                      ),
                    ],
                  ),
                ),
                Gap(80.h),
              ],
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            height: 60.h,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: showShadow
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : [], // shadow yo‘q
            ),
            child: Column(
              children: [
                BackTopButton(
                  turnOffPadding: false,
                  title: "Profil",
                  frontOnTap: () => widget.changePage(0),
                ),
                Gap(6.h),
              ],
            ),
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
