 
import 'package:ardualmuearid/config/widgets/merchant_bottom_nav_bar.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/screens/home_merchant_screen.dart';
import 'package:ardualmuearid/features/merchant_features/orders_merchant/presentation/screens/orders_screen_merchant.dart';
import 'package:ardualmuearid/features/merchant_features/platform_merchant/presentation/screens/platform_screen_merchant.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/screens/products_merchant.dart';
import 'package:ardualmuearid/features/merchant_features/profile_merchant/presentation/screens/profile_screen_merchant.dart';
import 'package:flutter/material.dart';

class MerchantSelectingFromBottomNavBar extends StatefulWidget {
  const MerchantSelectingFromBottomNavBar({super.key});

  @override
  State<MerchantSelectingFromBottomNavBar> createState() =>
      _MerchantSelectingFromBottomNavBarState();
}

class _MerchantSelectingFromBottomNavBarState extends State<MerchantSelectingFromBottomNavBar> {
  int currentIndex = 2;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: currentIndex);
  }

  List<Widget> screens = const [
    PlatformScreenMerchant(),
    ProductsMerchant(),
    HomeMerchantScreen(),
    OrdersScreenMerchant(),
    ProfileScreenMerchant(),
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
                child: MerchantCustomBottomNavBar(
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
