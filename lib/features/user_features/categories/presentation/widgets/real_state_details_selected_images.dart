import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RealStateDetailsSelectedImages extends StatefulWidget {
  const RealStateDetailsSelectedImages({super.key, required this.images});

  final List<String?>? images;
  @override
  State<RealStateDetailsSelectedImages> createState() =>
      _RealStateDetailsSelectedImagesState();
}

class _RealStateDetailsSelectedImagesState
    extends State<RealStateDetailsSelectedImages> {
  int selectedImage = 0;

  bool get hasImages => widget.images != null && widget.images!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: SizedBox(
            height: 280.h,
            width: double.infinity,
            child: Stack(
              children: [
                CustomCachedNetworkImage(
                  imageUrl: hasImages ? widget.images![selectedImage]! : "",
                  fit: BoxFit.fill,
                ),

                // Positioned(
                //   right: 20.w,
                //   top: 15.h,
                //   child: InkWell(
                //     onTap: () {},
                //     child: Container(
                //       width: 31.w,
                //       height: 31.h,
                //       padding: EdgeInsets.all(3.r),
                //       decoration: BoxDecoration(
                //         color: Colors.white,
                //         shape: BoxShape.circle,
                //         border: Border.all(
                //           color: const Color(0xFFD1D1DB),
                //           width: 1.w,
                //         ),
                //       ),
                //       child: Center(
                //         child: SvgPicture.asset(
                //           Assets.imagesNewwwInactiveHeart,
                //           width: 20.w,
                //           height: 20.h,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),

                // Positioned(
                //   left: 16.w,
                //   bottom: 17.h,
                //   child: SvgPicture.asset(
                //     Assets.imagesShare,
                //     width: 55.w,
                //     height: 55.h,
                //     fit: BoxFit.cover,
                //   ),
                // ),
              ],
            ),
          ),
        ),

        SizedBox(height: 8.h),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              hasImages ? widget.images!.length : 0,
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
                      child: CustomCachedNetworkImage(
                        imageUrl: hasImages ? widget.images![index]! : "",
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
