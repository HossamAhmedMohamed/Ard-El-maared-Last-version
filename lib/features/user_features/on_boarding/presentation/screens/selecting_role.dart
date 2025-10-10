import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/on_boarding/data/models/role_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SelectingRoleScreen extends StatefulWidget {
  const SelectingRoleScreen({super.key});

  @override
  State<SelectingRoleScreen> createState() => _SelectingRoleScreenState();
}

class _SelectingRoleScreenState extends State<SelectingRoleScreen>
    with SingleTickerProviderStateMixin {
  int? selectedRoleIndex;
  // late AnimationController _animationController;

  static List<RoleModel> roles = [
    RoleModel(
      role: "مشتري",
      description: "تصفح المنتجات واشتري بسهولة",
      image: Assets.imagesNewBuyer,
      width: 91.w,
      height: 102.h,
    ),
    RoleModel(
      role: "تاجر / شركة",
      description: "اعرض منتجاتك وابدأ البيع بعد موافقة الإدارة",
      image: Assets.imagesNewMerchant,
      width: 91.w,
      height: 102.h,
    ),
    RoleModel(
      role: "مروج ",
      description: "انضم كمروج وساعدنا في الترويج للمعارض",
      image: Assets.imagesNewMoraweg,
      width: 91.w,
      height: 100.h,
    ),
    RoleModel(
      role: "شركة شحن",
      description: "قدم خدمات الشحن والتوصيل بعد الموافقة",
      image: Assets.imagesNewDeliveryCompany,
      width: 91.w,
      height: 100.h,
    ),
    RoleModel(
      role: "مشهور",
      description: "سجل كمؤثر وشارك في الحملات التسويقية",
      image: Assets.imagesNewFamous,
      width: 91.w,
      height: 100.h,
    ),
  ];

  void _selectRole(int index) {
    setState(() {
      selectedRoleIndex = index;
    });
  }

  // Widget _buildSocialMediaIcons() {
  //   return AnimatedOpacity(
  //     opacity:
  //         selectedRoleIndex == roles.length - 1 ||
  //             selectedRoleIndex == roles.length - 2
  //         ? 0.8
  //         : 1.0,
  //     duration: const Duration(milliseconds: 300),
  //     child: Image.asset(
  //       Assets.imagesSocialMediaOnBoaring,
  //       width: 40.w,
  //       height: 120.h,
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: 65.h)),

                SliverToBoxAdapter(
                  child: Image.asset(
                    width: 40.w,
                    height: 70.h,
                    Assets.imagesColoredLogo,
                  ),
                ),

                SliverToBoxAdapter(child: SizedBox(height: 20.h)),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      children: [
                        FittedBox(
                          child: Text(
                            "اختر نوع الحساب",
                            style: AppStyle.styleBold22(context),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          "اختر نوع حسابك المناسب لك للتمكن من تسجيل الدخول",
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: const Color(0xFF7A7A7A),
                            fontFamily: "IBM Plex Sans Arabic",
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(child: SizedBox(height: 25.h)),

                SliverToBoxAdapter(
                  child: Stack(
                    children: [
                      Column(
                        children: List.generate(roles.length, (index) {
                          final isSelected = selectedRoleIndex == index;

                          return GestureDetector(
                            onTap: () => _selectRole(index),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              margin: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 12.h,
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 5.h,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFE8F4FD)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.accentBlue
                                      : const Color(0xFFDEDEDE),
                                  width: isSelected ? 1.5.w : 1.w,
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: const Color(
                                            0xFF2196F3,
                                          ).withAlpha(15),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            if (isSelected)
                                              AnimatedContainer(
                                                margin: EdgeInsets.only(
                                                  left: 5.w,
                                                ),
                                                duration: const Duration(
                                                  milliseconds: 200,
                                                ),
                                                child: Container(
                                                  width: 20.w,
                                                  height: 20.h,
                                                  padding: EdgeInsets.zero,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: AppColors
                                                            .accentBlue,
                                                        shape: BoxShape.circle,
                                                      ),
                                                  child: Icon(
                                                    Icons.check,
                                                    color: Colors.white,
                                                    size: 20.sp,
                                                  ),
                                                ),
                                              ),
                                            Text(
                                              roles[index].role,
                                              style:
                                                  AppStyle.styleBold20(
                                                    context,
                                                  ).copyWith(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 8.h),
                                        Text(
                                          roles[index].description,
                                          style:
                                              AppStyle.styleRegular14(
                                                context,
                                              ).copyWith(
                                                color: const Color(0xFF121217),
                                                fontFamily:
                                                    "IBM Plex Sans Arabic",
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(width: 50.w),
                                  Image.asset(
                                    width: roles[index].width,
                                    height: roles[index].height,
                                    roles[index].image,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),

                      // Positioned(
                      //   left: 100.w,
                      //   top:
                      //       (12.h * 2 + // margins
                      //       (10.h * 2) +
                      //       // paddings
                      //       85.h +
                      //       74.h +
                      //       100.h +
                      //       95.h + // estimated height of third item
                      //       (12.h * 2) + // margins
                      //       (10.h * 2) + // paddings
                      //       (MediaQuery.sizeOf(context).width > 1000
                      //           ? 80.h
                      //           : 40.h)), // estimated height of fourth item / 2
                      //   child: _buildSocialMediaIcons(),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE6E6E6), width: 1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18.r),
                topRight: Radius.circular(18.r),
              ),
              color: Colors.white,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 30.h),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 10.w),
                child: AnimatedOpacity(
                  opacity: selectedRoleIndex != null ? 1.0 : 0.6,
                  duration: const Duration(milliseconds: 300),
                  child: CustomElevatedButton(
                    height: 50.h,
                    verticalPadding: 0,
                    onPressed: selectedRoleIndex != null
                        ? () {
                            switch (selectedRoleIndex) {
                              case 0:
                                GoRouter.of(
                                  context,
                                ).push(AppRouter.buyerRegister);
                                break;

                              case 1:
                                GoRouter.of(
                                  context,
                                ).push(AppRouter.merchantOnBoarding);
                                break;

                              case 2:
                                GoRouter.of(
                                  context,
                                ).push(AppRouter.promoterOnBoarding);


                              case 3:
                               GoRouter.of(
                                  context,
                                ).push(AppRouter.deliveryOnBoarding);

                              case 4:
                                GoRouter.of(
                                  context,
                                ).push(AppRouter.promoterOnBoarding);

                              default:
                            }
                          }
                        : () {},
                    child: Text(
                      "التالي",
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
    );
  }
}
