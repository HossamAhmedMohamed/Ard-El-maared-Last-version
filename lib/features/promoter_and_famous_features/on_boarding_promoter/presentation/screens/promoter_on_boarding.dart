import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/on_boarding_promoter/data/models/promoter_on_boarding_model.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/on_boarding_promoter/presentation/widgets/on_boarding_page_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PromoterOnBoarding extends StatefulWidget {
  const PromoterOnBoarding({super.key});

  @override
  State<PromoterOnBoarding> createState() => _PromoterOnBoardingState();
}

class _PromoterOnBoardingState extends State<PromoterOnBoarding> {
  List<PromoterOnBoardingModel> onboardingData = [
    PromoterOnBoardingModel(
      image: Assets.imagesMorawegOnBoarding1,
      title: "أبدا رحلتك كمروج الان",
      description:
          "دورك الترويجي يبدأ هنا – اختر منتجات وابدأ في حملاتك التسويقية.",
    ),
    PromoterOnBoardingModel(
      image: Assets.imagesMorawegOnBoarding2,
      title: "تابع أدائك وارباحك",
      description: "اطلب تقارير المبيعات ومتابعة مستحقاتك خلال أي فترة تريدها",
    ),
    PromoterOnBoardingModel(
      image: Assets.imagesMorawegOnBoarding3,
      title: "ابدأ تسويقك بذكاء",
      description:
          "حدد المنتجات أو الماركات التي تريد الترويج لها وابدأ التسويق بذكاء.",
    ),
  ];

  int currentIndex = 0;

  void navigateToNextScreen() {
    GoRouter.of(context).push(AppRouter.promoterRegister);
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
          return OnboardingPromoterPageWidget(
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
