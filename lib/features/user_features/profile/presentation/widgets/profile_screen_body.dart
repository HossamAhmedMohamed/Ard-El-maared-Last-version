import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/profile/data/models/profile_selection_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProfileScreenBody extends StatelessWidget {
  const ProfileScreenBody({
    super.key,
    required this.fristSelections,
    required this.secondSelections,
    required this.thirdSelections,
    required this.fourthSelections,
  });
  final List<ProfileSelectionModel> fristSelections;
  final List<ProfileSelectionModel> secondSelections;
  final List<ProfileSelectionModel> thirdSelections;
  final List<ProfileSelectionModel> fourthSelections;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  spreadRadius: 2,
                  blurRadius: 4,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(fristSelections.length, (index) {
                return InkWell(
                  onTap: fristSelections[index].onTap,
                  child: SizedBox(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 10.h,
                            horizontal: 15.w,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    fristSelections[index].image,
                                    width: fristSelections[index].width,
                                    height: fristSelections[index].height,
                                    fit: BoxFit.contain,
                                  ),
                                  SizedBox(width: 10.w),
                                  Text(
                                    fristSelections[index].title,
                                    style: AppStyle.styleRegular14(context).copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                size: 16.sp,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        ),
                              
                        if (index != fristSelections.length - 1) ...[
                          // SizedBox(height: 5.h),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: const Color(0xFFEBEBEB),
                                  thickness: 1.w,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),


          SizedBox(height: 15.h),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  spreadRadius: 2,
                  blurRadius: 4,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(secondSelections.length, (index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                        horizontal: 15.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                secondSelections[index].image,
                                width: secondSelections[index].width,
                                height: secondSelections[index].height,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                secondSelections[index].title,
                                style: AppStyle.styleRegular14(context).copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                            Text(
                                 index == 0 ? "العربية" : index == 1 ? "EGP" : "مصر",
                                style: AppStyle.styleRegular13(context).copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF6C6C6C),
                                ),
                              ),
                        ],
                      ),
                    ),
          
                    if (index != fristSelections.length - 1) ...[
                      // SizedBox(height: 5.h),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: const Color(0xFFEBEBEB),
                              thickness: 1.w,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                );
              }),
            ),
          ),


            SizedBox(height: 15.h),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  spreadRadius: 2,
                  blurRadius: 4,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(thirdSelections.length, (index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                        horizontal: 15.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                thirdSelections[index].image,
                                width: thirdSelections[index].width,
                                height: thirdSelections[index].height,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                thirdSelections[index].title,
                                style: AppStyle.styleRegular14(context).copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 16.sp,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
          
                    if (index != fristSelections.length - 1) ...[
                      // SizedBox(height: 5.h),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: const Color(0xFFEBEBEB),
                              thickness: 1.w,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                );
              }),
            ),
          ),



            SizedBox(height: 15.h),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            padding: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  spreadRadius: 2,
                  blurRadius: 4,
                  offset: Offset(0, 2.h),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(fourthSelections.length, (index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                        horizontal: 15.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                fourthSelections[index].image,
                                width: fourthSelections[index].width,
                                height: fourthSelections[index].height,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                fourthSelections[index].title,
                                style: AppStyle.styleRegular14(context).copyWith(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 16.sp,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
          
                    if (index != fristSelections.length - 1) ...[
                      // SizedBox(height: 5.h),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: const Color(0xFFEBEBEB),
                              thickness: 1.w,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                );
              }),
            ),
          ),


          SizedBox(height: screenWidth >= 800 ? 150.h : 135.h)

        ],
      ),
    );
  }
}
