import 'package:blitz/config/theme/colors/theme_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../chat/pages/chat_page.dart';
import '../../leaders/pages/leaders_page.dart';
import '../../library/pages/library.dart';
import '../../main/pages/main_page.dart';
import '../../profile/pages/profile_page.dart';
import '../components/bottom_navigator_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  int pageIndex = 0;

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: 0, // <-- QABUL QILADI
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void changePage(int index, {int? tapIndex}) {
    if (tapIndex != null) {
      _tabController.animateTo(tapIndex);
    }

    setState(() {
      pageIndex = index;
    });
    final brightness = Theme.of(context).brightness;

    if (brightness == Brightness.light) {
      // Light Mode → status bar iconlar QORA
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark, // Android icon
          statusBarBrightness: Brightness.light, // iOS icon
        ),
      );
    } else {
      // Dark Mode → status bar iconlar OQ
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light, // Android icon
          statusBarBrightness: Brightness.dark, // iOS icon
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        top: !(pageIndex == 2),
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              IndexedStack(
                index: pageIndex,
                children: [
                  MainPage(changePage: changePage),
                  Library(
                    changePage: changePage,
                    tabController: _tabController,
                  ),
                  LeadersPage(),
                  ChatPage(),
                  ProfilePage(changePage: changePage),
                ],
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: BottomNavigatorBar(
                  onTap: changePage,
                  pageIndex: pageIndex,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
