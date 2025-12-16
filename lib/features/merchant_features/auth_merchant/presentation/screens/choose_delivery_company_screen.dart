import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/get_shipping_compaines_cubit/get_shipping_compaines_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/compaines_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ChooseDeliveryCompanyScreen extends StatefulWidget {
  const ChooseDeliveryCompanyScreen({super.key, required this.data});
  final Map<String, dynamic> data;
  @override
  State<ChooseDeliveryCompanyScreen> createState() =>
      _ChooseDeliveryCompanyScreenState();
}

class _ChooseDeliveryCompanyScreenState
    extends State<ChooseDeliveryCompanyScreen> {
  int? selectedRoleIndex;
  String companyId = "";

  @override
  void initState() {
    context.read<GetShippingCompainesCubit>().getShippingCompaines(
      countryCode: widget.data["countryCode"],
    );
    super.initState();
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
                                              "2- اختر شركة الشحن 📦",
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
                                                      text:
                                                          widget.data["country"]
                                                              as String,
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

                                          CompainesWidget(
                                            data: widget.data,
                                            selectedRoleIndex:
                                                selectedRoleIndex,
                                            onRoleSelected: (index , companies) {
                                              setState(() {
                                                selectedRoleIndex = index;
                                                companyId = companies[index].id;
                                              });
                                            },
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
                                              GoRouter.of(
                                                
                                                context,
                                              ).push(
                                                extra: {
                                                  "firstPage": widget.data,
                                                  "companyId": companyId
                                                },
                                                AppRouter.storeTrialType);
                                            }
                                          : () {},
                                      child: Row(
                                        children: [
                                          Text(
                                            "الخطوة التالي",
                                            style: AppStyle.styleSemiBold20(
                                              context,
                                            ).copyWith(color: AppColors.white),
                                          ),
                                          SizedBox(width: 10.w),
                                          Icon(
                                            color: Colors.white,
                                            Icons.arrow_forward_ios,
                                            size: 20.sp,
                                          ),
                                        ],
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
