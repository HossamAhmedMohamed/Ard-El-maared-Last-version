import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/models/advertisements_model/ads_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AdsViewBuilding extends StatefulWidget {
  const AdsViewBuilding({super.key, required this.ad, this.isShown});
  final AdvertisementsModel ad;
  final bool? isShown;

  @override
  State<AdsViewBuilding> createState() => _AdsViewBuildingState();
}

class _AdsViewBuildingState extends State<AdsViewBuilding> {
  int currentIndex = 0;
  final pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // if (isShown ?? true) ...[
        //   Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 15.w),
        //     child: SearchAppBar(
        //       readOnly: true,
        //       onTap: () {
        //         GoRouter.of(context).push(AppRouter.searchRealEstatesScreen);
        //       },
        //       hintText: "هل تبحث عن شئ معين ؟",
        //       isShownSuffixIcon: const SizedBox(),
        //     ),
        //   ),
        //   SizedBox(height: 30.h),
        // ],
        Container(
          height: screenWidth > 800 ? 350.h : 280.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: widget.ad.imageUrls.isEmpty || widget.ad.imageUrls == []
              ? Center(
                  child: Text(
                    "لا يوجد صور لهذا الاعلان",
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(color: Colors.black, fontFamily: "Almarai"),
                  ),
                )
              : PageView.builder(
                  controller: pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemCount: widget.ad.imageUrls.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: CustomCachedNetworkImage(
                        imageUrl: widget.ad.imageUrls[index],
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
        ),

        SizedBox(height: 10.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.ad.imageUrls.length,
            (index) => Container(
              margin: EdgeInsets.symmetric(horizontal: 2.w),
              width: currentIndex == index ? 26.w : 7.w,
              height: currentIndex == index ? 5.h : 7.h,
              decoration: BoxDecoration(
                color: currentIndex == index
                    ? AppColors.accentBlue
                    : const Color(0xFFD8D8D8),
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
        ),

        SizedBox(height: 20.h),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.ad.titleAr,

                style: AppStyle.styleRegular16(context).copyWith(
                  color: const Color(0xFF3F3D56),
                  fontWeight: FontWeight.w600,
                  fontFamily: "Almarai",
                ),
                // textDirection: TextDirection.ltr
                // ,
              ),

              SizedBox(height: 8.h),

              Text(
                widget.ad.descriptionAr,

                style: AppStyle.styleRegular14(context).copyWith(
                  color: const Color(0xFF3F3D56),
                  fontFamily: "Almarai",
                ),
                // textDirection: TextDirection.ltr
                // ,
              ),

              SizedBox(height: 12.h),

              Text(
                "${widget.ad.productPrice} ${widget.ad.currency}",
                style: AppStyle.styleRegular16(context).copyWith(
                  color: AppColors.accentBlue,
                  fontWeight: FontWeight.w700,
                  fontFamily: "Almarai",
                ),
              ),

              SizedBox(height: 20.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.ad.clicksCount.toString(),
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: const Color(0xFF6C6C89),
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(width: 4.w),

                      SvgPicture.asset(
                        Assets.imagesShareAuction,
                        width: 19.w,
                        height: 19.h,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),

                  SizedBox(width: 20.w),

                  Row(
                    children: [
                      Text(
                        widget.ad.viewsCount.toString(),
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: const Color(0xFF6C6C89),
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(width: 4.w),

                      SvgPicture.asset(
                        Assets.imagesViewAuction,
                        width: 16.w,
                        height: 16.h,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
