import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCartProductSkeletonizer extends StatefulWidget {
  const CustomCartProductSkeletonizer({
    super.key,
    required this.screenWidth,
  });

  final double screenWidth;

  @override
  State<CustomCartProductSkeletonizer> createState() => _CustomCartProductSkeletonizerState();
}

class _CustomCartProductSkeletonizerState extends State<CustomCartProductSkeletonizer> {

  Widget buildCounterButton(IconData icon, bool isPlus) {
      return Container(
        width: 25.w,
        height: 25.h,
        decoration: BoxDecoration(
          color: isPlus ? AppColors.accentBlue : Colors.white,
          borderRadius: BorderRadius.circular(50.r),
          border: Border.all(color: const Color(0xFF6C6C89), width: 0.5.w),
        ),
        child: Icon(
          icon,
          size: 14.sp,
          color: isPlus ? Colors.white : const Color(0xFF6C6C89),
        ),
      );
    }


      int counter = 1;

    void updateCounter(int value) {
      setState(() {
        counter = value;
      });
    }

     
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getContainerBoxDecoration(),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 10.h,
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0.h,
            left: 0.w,
            child: Icon(
              size: 24.sp,
              Icons.delete_outlined,
              color: AppColors.primaryColor,
            ),
          ),
          Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: widget.screenWidth > 600 ? 90.w : 66.w,
                    child: AspectRatio(
                      aspectRatio: 1.0,
                      child: Image.asset(
                        Assets.imagesPerfuiemBlack,
                      ),
                    ),
                  ),
                  SizedBox(width: 15.w),
    
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
    
                          "Perfume",
                          style: AppStyle.styleRegular16(context)
                              .copyWith(
                                color: const Color(0xFF3F3D56),
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        SizedBox(height: 5.h),
    
                        Row(
                          children: [
                            Text(
                              "اللون :",
                              style:
                                  AppStyle.styleRegular14(
                                    context,
                                  ).copyWith(
                                    color: const Color(0xFF2D2D2D),
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
    
                            SizedBox(width: 5.w),
    
                            Text(
                              "ابيض",
                              style:
                                  AppStyle.styleRegular14(
                                    context,
                                  ).copyWith(
                                    color: const Color(0xFF2D2D2D),
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
    
                            SizedBox(width: 15.w),
    
                            Text(
                              "المقاس: 30",
                              style:
                                  AppStyle.styleRegular14(
                                    context,
                                  ).copyWith(
                                    color: const Color(0xFF2D2D2D),
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
    
                  SizedBox(width: 24.w, height: 24.h),
                ],
              ),
    
              SizedBox(height: 10.h),
    
              const Row(
                children: [
                  Expanded(
                    child: Divider(color: Color(0xFFF0F0F0)),
                  ),
                ],
              ),
              SizedBox(height: 5.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "اجمالي : ",
                          style: AppStyle.styleRegular13(context)
                              .copyWith(
                                color: AppColors.black,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
    
                        SizedBox(width: 5.w),
                        Text(
                          "60 ر.ق",
                          style: AppStyle.styleRegular14(context)
                              .copyWith(
                                color: AppColors.accentBlue,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
    
                        SizedBox(width: 7.w),
                      ],
                    ),
    
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15.w,
                        vertical: 10.h,
                      ),
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          side: BorderSide(
                            color: const Color(0xFFDEDEDE),
                            width: 0.84.w,
                          ),
                        ),
                        color: Colors.white,
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (counter < 100) {
                                updateCounter(counter + 1);
                              }
                            },
                            child: buildCounterButton(
                              Icons.add,
                              true,
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: 15.w,
                            ),
                            child: Center(
                              child: Text(
                                '$counter',
                                 
                                style:
                                    AppStyle.styleRegular13(
                                      context,
                                    ).copyWith(
                                      fontFamily: "Inter",
                                      color: AppColors.accentBlue,
                                    ),
                              ),
                            ),
                          ),
    
                          GestureDetector(
                            onTap: () {
                              if (counter > 1) {
                                updateCounter(counter - 1);
                              }
                            },
                            child: buildCounterButton(
                              Icons.remove,
                              false,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}