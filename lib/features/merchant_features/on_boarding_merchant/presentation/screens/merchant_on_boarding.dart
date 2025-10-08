import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/merchant_features/on_boarding_merchant/data/models/merchant_on_boarding_model.dart';
import 'package:ardualmuearid/features/merchant_features/on_boarding_merchant/presentation/widgets/on_boarding_page_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MerchantOnBoarding extends StatefulWidget {
  const MerchantOnBoarding({super.key});

  @override
  State<MerchantOnBoarding> createState() => _MerchantOnBoardingState();
}

class _MerchantOnBoardingState extends State<MerchantOnBoarding> {
  List<MerchantOnBoardingModel> onboardingData = [
    MerchantOnBoardingModel(
      image: Assets.imagesMerchantOnBoarding1,
      title: "أبدأ رحلتك كتاجر الآن",
      description:
          "ابدأ رحلتك معنا كتاجر، واعرض منتجاتك لآلاف العملاء بخطوات بسيطة وسريعة",
    ),
    MerchantOnBoardingModel(
      image: Assets.imagesMerchantOnBoarding2,
      title: "تابع مبيعاتك وأرباحك",
      description:
          " تابع مبيعاتك وأرباحك عبر تقارير دقيقة تساعدك على تطوير عملك بثقة.",
    ),
    MerchantOnBoardingModel(
      image: Assets.imagesMerchantOnBoaring3,
      title: "أبدأ الان وسجل كتاجر",
      description: "🚀 ابدأ الآن، وسجّل كتاجر لتجعل متجرك متاحاً للعالم.",
    ),
  ];

  int currentIndex = 0;

  void navigateToNextScreen() {
    GoRouter.of(context).push(AppRouter.merchantRegisterFirstPage);
  }

  PageController pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView.builder(
        controller: pageController,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemCount: onboardingData.length,
        itemBuilder: (context, index) {
          return OnboardingPageWidget(
            model: onboardingData[index],
            pageController: pageController,
            onLastPageChanged: navigateToNextScreen,
            currentIndex: currentIndex,
            onboardingData: onboardingData,
          );
        },
      ),
    );
  }
}
