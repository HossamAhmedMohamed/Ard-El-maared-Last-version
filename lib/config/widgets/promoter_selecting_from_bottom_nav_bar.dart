 
 
import 'package:ardualmuearid/config/widgets/promoter_bottom_nav_bar.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/categories_promoter/presentation/screens/promoter_categories.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/home_promoter/presentation/screens/promoter_home.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/platforms_promoter/presentation/screens/promoter_platform_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/profile_promoter/presentation/screens/promoter_profile_screen.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/screens/promoter_tarweeg_screen.dart';
import 'package:flutter/material.dart';

class PromoterSelectingFromBottomNavBar extends StatefulWidget {
  const PromoterSelectingFromBottomNavBar({super.key});

  @override
  State<PromoterSelectingFromBottomNavBar> createState() =>
      _PromoterSelectingFromBottomNavBarState();
}

class _PromoterSelectingFromBottomNavBarState extends State<PromoterSelectingFromBottomNavBar> {
  int currentIndex = 2;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: currentIndex);
  }

  List<Widget> screens = const [
    PromoterPlatformScreen(),
    PromoterCategories(),
    PromoterHomeScreen(),
    PromoterTarweegScreen(),
    PromoterProfileScreen(),
    // ReelsScreen(),
    // MyCartScreen(),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool _handleBackPressed() {
    if (currentIndex != 2) {
      _pageController.jumpToPage(2);
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: currentIndex == 2,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _handleBackPressed();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              children: screens,
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                child: PromoterCustomBottomNavBar(
                  selectedIndex: currentIndex,
                  onItemTapped: (index) {
                    if (index == 0 && currentIndex == 0) {
                    } else {
                      _pageController.jumpToPage(index);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
