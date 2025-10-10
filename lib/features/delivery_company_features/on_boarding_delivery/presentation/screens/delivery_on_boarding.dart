import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/delivery_company_features/on_boarding_delivery/data/models/delivery_on_boarding_model.dart';
import 'package:ardualmuearid/features/delivery_company_features/on_boarding_delivery/presentation/widgets/delivery_on_boarding_page_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DeliveryOnBoarding extends StatefulWidget {
  const DeliveryOnBoarding({super.key});

  @override
  State<DeliveryOnBoarding> createState() => _DeliveryOnBoardingState();
}

class _DeliveryOnBoardingState extends State<DeliveryOnBoarding> {
  List<DeliveryOnBoardingModel> onboardingData = [
    DeliveryOnBoardingModel(
      image: Assets.imagesDeliveryOnBoarding1,
      title: "أبدا رحلتك كشركة الشحن",
      description:
          "إدارة الطلبات، متابعة مستحقاتك، وتنظيم الشحن كله في مكان واحد",
    ),
    DeliveryOnBoardingModel(
      image: Assets.imagesDeliveryOnBoarding2,
      title: "التوصيل أسهل معنا !",
      description:
          "حدد الدول التي تشحن إليها وأنواع البضائع التي تتعامل معها بسهولة",
    ),
  ];

  int currentIndex = 0;

  void navigateToNextScreen() {
    GoRouter.of(context).push(AppRouter.deliveryRegisterFirstPage);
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
          return DeliveryOnBoardingPageWidget(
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
