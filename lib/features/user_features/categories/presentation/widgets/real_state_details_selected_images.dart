import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class RealStateDetailsSelectedImages extends StatefulWidget {
  const RealStateDetailsSelectedImages({super.key});

  @override
  State<RealStateDetailsSelectedImages> createState() =>
      _RealStateDetailsSelectedImagesState();
}

class _RealStateDetailsSelectedImagesState
    extends State<RealStateDetailsSelectedImages> {
  List<String> images = [
    Assets.imagesRealEstateDetails1,
    Assets.imagesRealEstateDetails2,
    Assets.imagesRealEstateDetails3,
    Assets.imagesRealEstateDetails4,
    
  ];

  int selectedImage = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 15.w),
          child: SizedBox(
            height: 280.h,
            width: double.infinity,
            child: Stack(
              children: [
                Image.asset(
                  width: double.infinity,
                  images[selectedImage], fit: BoxFit.fill),
          
                Positioned(
                  right: 20.w,
                  top: 15.h,
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      width: 31.w,
                      height: 31.h,
                      padding: EdgeInsets.all(3.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFD1D1DB),
                          width: 1.w,
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          Assets.imagesNewwwInactiveHeart,
                          width: 20.w,
                          height: 20.h,
                        ),
                      ),
                    ),
                  ),
                ),
          
                Positioned(
                  left: 16.w,
                  bottom: 17.h,
                  child: SvgPicture.asset(
                    Assets.imagesShare,
                    width: 55.w,
                    height: 55.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 8.h),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              images.length,
              (index) => Padding(
                padding: EdgeInsets.only(
                  left: 10.w,
                  right: index == 0 ? 15.w : 0.w,
                ),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedImage = index;
                    });
                  },
                  child: Container(
                    width: 75.w,
                    height: 82.h,
          
                    decoration: BoxDecoration(
                      border: selectedImage == index
                          ? Border.all(color: AppColors.black, width: 3.w)
                          : null,
          
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: Image.asset(
                        images[index],
                        width: 75.w,
                        height: 82.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
