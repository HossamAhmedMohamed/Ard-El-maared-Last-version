import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class CreateCodeForPromotingScreen extends StatelessWidget {
  const CreateCodeForPromotingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFFFAFAFA),

      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "انشاء الكود",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF3F3D56),
              ),
            ),

            leading: const SizedBox(),
            actions: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: Icon(
                  Icons.arrow_forward,
                  color: const Color(0xFF292D32),
                  size: 24.sp,
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "الكود الخاص بالمنتج",
                    style: AppStyle.styleSemiBold20(context).copyWith(
                      color: const Color(0xFF3F3D56),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Padding(
                    padding: EdgeInsets.only(left: 20.w),
                    child: Text(
                      "انسخ الكود أو الرابط وشاركه مع متابعيك على وسائل التواصل الاجتماعي. أي عملية شراء تتم من خلاله تضاف أرباحها مباشرةً إلى حسابك.",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: const Color(0xFF989898),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: const Color(0xFFDEDEDE),
                    width: 1.w,
                  ),
                ),

                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "نسخ",
                              style: AppStyle.styleRegular16(context).copyWith(
                                color: const Color(0xFF6C6C89),
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            SizedBox(width: 10.w),

                            GestureDetector(
                              onTap: () {
                                Clipboard.setData(
                                  const ClipboardData(text: "A3W211\$"),
                                );

                                Fluttertoast.showToast(
                                  msg: "A3W211\$ تم نسخ الكود",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.TOP,
                                  timeInSecForIosWeb: 1,
                                  backgroundColor: AppColors.accentBlue,
                                  textColor: Colors.white,
                                  fontSize: 16.sp,
                                );
                              },
                              child: SvgPicture.asset(
                                width: 24.w,
                                height: 24.h,
                                fit: BoxFit.contain,
                                Assets.imagesClipboard,
                              ),
                            ),
                          ],
                        ),

                        const Spacer(),

                        Text(
                          textDirection: TextDirection.ltr,
                          "A3W211\$",
                          style: AppStyle.styleBold24(context).copyWith(
                            color: AppColors.accentBlue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,

                children: [
                  CustomElevatedButtonWithoutGradient(
                    verticalPadding: 13.h,
                    elevation: 0,
                    backgroundColor: AppColors.accentBlue,
                    child: Text(
                      "مشاركة الان",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
