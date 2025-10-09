import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/models/delivery_company_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ChooseDeliveryCompanyScreen extends StatefulWidget {
  const ChooseDeliveryCompanyScreen({super.key});

  @override
  State<ChooseDeliveryCompanyScreen> createState() =>
      _ChooseDeliveryCompanyScreenState();
}

class _ChooseDeliveryCompanyScreenState
    extends State<ChooseDeliveryCompanyScreen> {
  int? selectedRoleIndex;
  // late AnimationController _animationController;

  static List<DeliveryCompanyModel> companies = [
    DeliveryCompanyModel(
      name: "شركة تربو للشحن",
      image: Assets.imagesTurboCompany,
      rate: "4.5",
      pricePerKilogram: '50 EGP',
      deliveryTime: '2–5 أيام',
    ),
    DeliveryCompanyModel(
      name: "شركة بوسطه للشحن",
      image: Assets.imagesBostaCompany,
      rate: "4.7",
      pricePerKilogram: '46 EGP',
      deliveryTime: '3–5 أيام',
    ),
    DeliveryCompanyModel(
      name: "شركة الايمان للشحن الدولي",
      image: Assets.imagesTruckCompany,
      rate: "4.0",
      pricePerKilogram: '40 EGP',
      deliveryTime: 'خلال اسبوع',
    ),
  ];

  void _selectRole(int index) {
    setState(() {
      selectedRoleIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: screenHeight * 0.22,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFA8D5A8), AppColors.accentDarkBlue],

                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Image.asset(
                Assets.imagesMerchantRegisterTopPhotoRemovebgPreview,
                fit: BoxFit.contain,

                color: Colors.white.withAlpha(150),
                // color: Colors.white.withOpacity(0.55),
                colorBlendMode: BlendMode.modulate,
              ),
            ),

            Positioned(
              top: 60.h,
              left: 20.w,
              child: GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop();
                },
                child: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.accentDarkBlue,
                      size: 20.sp,
                    ),
                  ),
                ),
              ),
            ),

            Positioned.fill(
              top: screenHeight * 0.18,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Container(
                        // width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.r),
                            topRight: Radius.circular(20.r),
                          ),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: CustomScrollView(
                                slivers: [
                                  SliverToBoxAdapter(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20.w,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(height: 20.h),
                                          Center(
                                            child: Text(
                                              "اختر شركه شحن ",
                                              style:
                                                  AppStyle.styleBold24(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.accentBlue,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                            ),
                                          ),

                                          SizedBox(height: 8.h),

                                          Center(
                                            child: Text(
                                              textAlign: TextAlign.center,
                                              "ابدأ باختيار شركة الشحن التي تناسب احتياجاتك ",
                                              style:
                                                  AppStyle.styleRegular14(
                                                    context,
                                                  ).copyWith(
                                                    color: const Color(
                                                      0xFF7A7A7A,
                                                    ),
                                                  ),
                                            ),
                                          ),

                                          SizedBox(height: 25.h),

                                          Text(
                                            "شركات الشحن المناسبة لبياناتك",
                                            style:
                                                AppStyle.styleSemiBold20(
                                                  context,
                                                ).copyWith(
                                                  color: const Color(
                                                    0xFF3F3D56,
                                                  ),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),

                                          SizedBox(height: 10.h),

                                          Row(
                                            children: [
                                              Icon(
                                                Icons.place_outlined,
                                                color: AppColors.accentBlue,
                                                size: 20.sp,
                                              ),
                                              SizedBox(width: 5.w),
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "التوصيل الي   ",
                                                      style:
                                                          AppStyle.styleRegular16(
                                                            context,
                                                          ).copyWith(
                                                            color: AppColors
                                                                .accentBlue,
                                                          ),
                                                    ),

                                                    TextSpan(
                                                      text: "مصر",
                                                      style:
                                                          AppStyle.styleRegular16(
                                                            context,
                                                          ).copyWith(
                                                            color: const Color(
                                                              0xFF3F3D56,
                                                            ),
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 10.h),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: List.generate(companies.length, (
                                              index,
                                            ) {
                                              final isSelected =
                                                  selectedRoleIndex == index;

                                              return GestureDetector(
                                                onTap: () => _selectRole(index),
                                                child: AnimatedContainer(
                                                  duration: const Duration(
                                                    milliseconds: 300,
                                                  ),
                                                  curve: Curves.easeInOut,
                                                  margin: EdgeInsets.symmetric(
                                                    vertical: 12.h,
                                                  ),
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 10.w,
                                                    vertical: 10.h,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: isSelected
                                                        ? const Color(
                                                            0xFFE8F4FD,
                                                          )
                                                        : Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16.r,
                                                        ),
                                                    border: Border.all(
                                                      color: isSelected
                                                          ? AppColors.accentBlue
                                                          : const Color(
                                                              0xFFDEDEDE,
                                                            ),
                                                      width: isSelected
                                                          ? 1.5.w
                                                          : 1.w,
                                                    ),
                                                    boxShadow: isSelected
                                                        ? [
                                                            BoxShadow(
                                                              color:
                                                                  const Color(
                                                                    0xFF2196F3,
                                                                  ).withAlpha(
                                                                    15,
                                                                  ),
                                                              blurRadius: 8,
                                                              offset:
                                                                  const Offset(
                                                                    0,
                                                                    2,
                                                                  ),
                                                            ),
                                                          ]
                                                        : null,
                                                  ),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Image.asset(
                                                        width: 53.w,
                                                        height: 53.h,
                                                        fit: BoxFit.contain,
                                                        companies[index].image,
                                                      ),

                                                      SizedBox(width: 15.w),
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              companies[index]
                                                                  .name,
                                                              style: AppStyle.styleRegular16(context).copyWith(
                                                                color:
                                                                    isSelected
                                                                    ? AppColors
                                                                          .accentBlue
                                                                    : const Color(
                                                                        0xFF3F3D56,
                                                                      ),
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              height: 6.h,
                                                            ),
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  companies[index]
                                                                      .rate,
                                                                  style:
                                                                      AppStyle.styleRegular14(
                                                                        context,
                                                                      ).copyWith(
                                                                        color: const Color(
                                                                          0xFF484C52,
                                                                        ),
                                                                      ),
                                                                ),

                                                                Icon(
                                                                  Icons.star,
                                                                  color: Colors
                                                                      .amber,
                                                                  size: 15.sp,
                                                                ),

                                                                SizedBox(
                                                                  width: 4.w,
                                                                ),
                                                                Text(
                                                                  "(50  تقييم)",
                                                                  style:
                                                                      AppStyle.styleRegular14(
                                                                        context,
                                                                      ).copyWith(
                                                                        color: const Color(
                                                                          0xFFF9B023,
                                                                        ),
                                                                      ),
                                                                ),
                                                              ],
                                                            ),

                                                            SizedBox(
                                                              height: 6.h,
                                                            ),

                                                            Row(
                                                              children: [
                                                                SvgPicture.asset(
                                                                  width: 20.w,
                                                                  height: 20.h,
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  Assets
                                                                      .imagesDeliveryMerchantProfile,
                                                                ),

                                                                SizedBox(
                                                                  width: 10.w,
                                                                ),

                                                                Text(
                                                                  companies[index]
                                                                      .deliveryTime,
                                                                  style:
                                                                      AppStyle.styleRegular14(
                                                                        context,
                                                                      ).copyWith(
                                                                        color: const Color(
                                                                          0xFF484C52,
                                                                        ),
                                                                      ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      ),

                                                      SizedBox(width: 10.w),

                                                      Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          SizedBox(
                                                            height: 10.h,
                                                          ),
                                                          Text(
                                                            textDirection:
                                                                TextDirection
                                                                    .ltr,
                                                            companies[index]
                                                                .pricePerKilogram,
                                                            style:
                                                                AppStyle.styleSemiBold20(
                                                                  context,
                                                                ).copyWith(
                                                                  color: const Color(
                                                                    0xFF3F3D56,
                                                                  ),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                          ),
                                                          SizedBox(
                                                            height: 10.h,
                                                          ),

                                                          Text(
                                                            "لكل 1 كجم",
                                                            style:
                                                                AppStyle.styleRegular13(
                                                                  context,
                                                                ).copyWith(
                                                                  color: const Color(
                                                                    0xFF6C6C89,
                                                                  ),
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            }),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFFE6E6E6),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(18.r),
                                  topRight: Radius.circular(18.r),
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 30.h,
                                ),
                                child: Container(
                                  margin: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                  ),
                                  child: AnimatedOpacity(
                                    opacity: selectedRoleIndex != null
                                        ? 1.0
                                        : 0.6,
                                    duration: const Duration(milliseconds: 300),
                                    child: CustomElevatedButtonWithoutGradient(
                                      backgroundColor: AppColors.accentBlue,
                                      elevation: 0,
                                      verticalPadding: 13.h,
                                      onPressed: selectedRoleIndex != null
                                          ? () {
                                              GoRouter.of(context).push(
                                                AppRouter
                                                    .merchantSelectingFromBottomNavBar,
                                              );
                                            }
                                          : () {},
                                      child: Text(
                                        "ارسال بياناتك",
                                        style: AppStyle.styleBold16(
                                          context,
                                        ).copyWith(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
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
