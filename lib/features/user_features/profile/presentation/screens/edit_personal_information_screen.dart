import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class EditPersonalInformationScreen extends StatelessWidget {
  const EditPersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "تعديل بياناتك",
              style: AppStyle.styleRegular14(
                context,
              ).copyWith(color: AppColors.black, fontWeight: FontWeight.w500),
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

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "تعديل الصورة الشخصية",
                    style: AppStyle.styleBold16(context).copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.accentBlue,
                          width: 1.w,
                        ),
                      ),
                      child: Image.asset(
                        Assets.imagesProfilePhoto,
                        height: 148.h,
                        width: 148.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Text(
                    "تعديل البيانات الشخصية",
                    style: AppStyle.styleBold16(context).copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Row(
                    children: [
                      Text(
                        "الاسم",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.black),
                      ),

                      SizedBox(width: 15.w),

                      SvgPicture.asset(Assets.imagesEditInfo),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  const CustomTextFormField(
                    enabled: false,
                    initialValue: "محمد صلاح",
                  ),

                  SizedBox(height: 25.h),

                  Row(
                    children: [
                      Text(
                        "البريد الالكتروني",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.black),
                      ),

                      SizedBox(width: 15.w),

                      SvgPicture.asset(Assets.imagesEditInfo),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  const CustomTextFormField(
                    enabled: false,
                    initialValue: "محمد صلاح",
                  ),

                  SizedBox(height: 25.h),

                  Row(
                    children: [
                      Text(
                        "رقم الهاتف",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.black),
                      ),

                      SizedBox(width: 15.w),

                      SvgPicture.asset(Assets.imagesEditInfo),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  const CustomTextFormField(
                    enabled: false,
                    initialValue: "محمد صلاح",
                  ),

                  SizedBox(height: 50.h),

                  CustomElevatedButtonWithoutGradient(
                    verticalPadding: 12.h,
                    backgroundColor: AppColors.accentBlue,

                    onPressed: () {},

                    child: Text(
                      "حفظ",
                      style: AppStyle.styleRegular16(context).copyWith(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
