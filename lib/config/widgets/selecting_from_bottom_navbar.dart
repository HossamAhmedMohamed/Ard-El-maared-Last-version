import 'package:ardualmuearid/config/widgets/bottom_nav_bar.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/screens/add_advertisement_first_screen.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/screens/categories_screen.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/screens/home_screen.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/screens/orders_screen.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/screens/platforms_screen.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class SelectingFromBottomNavBar extends StatefulWidget {
  const SelectingFromBottomNavBar({super.key});

  @override
  State<SelectingFromBottomNavBar> createState() =>
      _SelectingFromBottomNavBarState();
}

class _SelectingFromBottomNavBarState extends State<SelectingFromBottomNavBar> {
  int currentIndex = 2;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: currentIndex);
  }

  List<Widget> screens = const [
    PlatformsScreen(),
    CategoriesScreen(),
    HomeScreen(),
    AddAdvertisementFirstScreen(),
    ProfileScreen(),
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
                child: CustomBottomNavBar(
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
