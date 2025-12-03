import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../components/degree_box.dart';
import '../components/leader_box.dart';
import '../components/student_rating_info.dart';

class LeadersPage extends StatefulWidget {
  const LeadersPage({super.key});

  @override
  State<LeadersPage> createState() => _LeadersPageState();
}

class _LeadersPageState extends State<LeadersPage>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late AnimationController _controller3;

  late Animation<double> _animation1;
  late Animation<double> _animation2;
  late Animation<double> _animation3;

  late TabController tabController1;
  int degreeIndex = 1;
  int selectedTabIndex = 0;

  void changeDegree(int index) {
    if (index != degreeIndex) {
      setState(() {
        degreeIndex = index;
      });
    }
  }

  void changeTab(int index) {
    setState(() {
      selectedTabIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    tabController1 = TabController(length: 2, vsync: this);
    tabController1.addListener(() {
      if (!tabController1.indexIsChanging) {
        changeTab(tabController1.index);
      }
    });

    _controller1 = AnimationController(
      duration: Duration(milliseconds: 2500),
      vsync: this,
    )..repeat(reverse: true);

    _animation1 = Tween<double>(
      begin: -8,
      end: 8,
    ).animate(CurvedAnimation(parent: _controller1, curve: Curves.easeInOut));

    _controller2 = AnimationController(
      duration: Duration(milliseconds: 3000),
      vsync: this,
    )..repeat(reverse: true);

    _animation2 = Tween<double>(
      begin: -6,
      end: 6,
    ).animate(CurvedAnimation(parent: _controller2, curve: Curves.easeInOut));

    _controller3 = AnimationController(
      duration: Duration(milliseconds: 3500),
      vsync: this,
    )..repeat(reverse: true);

    _animation3 = Tween<double>(
      begin: -5,
      end: 5,
    ).animate(CurvedAnimation(parent: _controller3, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    tabController1.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            title: Center(
              child: Text(
                "Leaderboard",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 20.sp,
                ),
              ),
            ),
            expandedHeight: 380.h - MediaQuery.of(context).padding.top,
            pinned: true,
            stretch: true,
            backgroundColor: Color.fromRGBO(37, 41, 216, 1),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Positioned(
                    left: -1,
                    right: 0,
                    child: SvgPicture.asset(
                      "assets/svg_icons/leaders_bg.svg",
                      width: MediaQuery.of(context).size.width,
                      height: 380.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _animation1,
                    builder: (context, child) => Positioned(
                      top: 117.h + _animation1.value,
                      right: 0,
                      left: 0,
                      child: child!,
                    ),
                    child: LeaderBox(
                      image:
                          "https://media.istockphoto.com/id/1399565382/photo/young-happy-mixed-race-businessman-standing-with-his-arms-crossed-working-alone-in-an-office.jpg?s=612x612&w=0&k=20&c=buXwOYjA_tjt2O3-kcSKqkTp2lxKWJJ_Ttx2PhYe3VM=",
                      name: "Abdulloh\nShojalilov",
                      place: 1,
                      score: "99%",
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _animation2,
                    builder: (context, child) => Positioned(
                      top: 200.h + _animation2.value,
                      left: 47.w,
                      child: child!,
                    ),
                    child: LeaderBox(
                      image:
                          "https://thumbs.dreamstime.com/b/high-school-student-29699566.jpg",
                      name: "Muzaffar\nAzizbekov",
                      place: 2,
                      score: "95%",
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _animation3,
                    builder: (context, child) => Positioned(
                      top: 200.h + _animation3.value,
                      right: 47.w,
                      child: child!,
                    ),
                    child: LeaderBox(
                      image:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTAXaG33Bhqe6mWbT_7PqdO2pQ1gfScozTqJA&s",
                      name: "Jabbor\nJumanov",
                      place: 3,
                      score: "90%",
                    ),
                  ),
                ],
              ),
            ),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(20),
              child: Container(
                height: 15.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                  ),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(color: Colors.white, offset: Offset(0, 6)),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset("assets/svg_icons/indecator_sheet.svg"),
                  ],
                ),
              ),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _StickyHeaderDelegate(
              minHeight: 120.h,
              maxHeight: 120.h,
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    Gap(16.h),
                    DegreeBox(onTap: changeDegree, studentIndex: degreeIndex),
                    TabBar(
                      controller: tabController1,
                      dividerHeight: 0,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorPadding: EdgeInsets.only(bottom: 4.h),
                      indicatorColor: Color.fromRGBO(37, 41, 216, 1),
                      labelColor: Color.fromRGBO(0, 0, 0, 1),
                      unselectedLabelColor: Color.fromRGBO(170, 170, 170, 1),
                      unselectedLabelStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 16 / 14,
                      ),
                      labelStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 16 / 14,
                      ),
                      tabs: [
                        Tab(text: "Filial bo’yicha"),
                        Tab(text: "Guruh bo’yicha"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: tabController1,
          children: [
            ListView.separated(
              separatorBuilder: (context, index) {
                return Divider(
                  height: 0,
                  thickness: 0.3,
                  color: Color.fromRGBO(170, 170, 170, 0.3),
                );
              },
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
              ).copyWith(bottom: 70.h),
              itemCount: 100,
              itemBuilder: (_, i) => StudentRatingInfo(
                score: "88%",
                name: "Jamila Tursunova",
                placeNumber: "${i + 4}",
                image:
                    "https://www.lingayasvidyapeeth.edu.in/sanmax/wp-content/uploads/2023/07/studentlife.webp",
              ),
            ),
            ListView.separated(
              separatorBuilder: (context, index) {
                return Divider(
                  height: 0,
                  thickness: 0.3,
                  color: Color.fromRGBO(170, 170, 170, 0.3),
                );
              },
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
              ).copyWith(bottom: 70.h),
              itemCount: 100,
              itemBuilder: (_, i) => StudentRatingInfo(
                score: "88%",
                name: "Jamila Tursunova",
                placeNumber: "${i + 4}",
                image:
                    "https://www.lingayasvidyapeeth.edu.in/sanmax/wp-content/uploads/2023/07/studentlife.webp",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _StickyHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _StickyHeaderDelegate oldDelegate) {
    return oldDelegate.child != child;
  }
}
