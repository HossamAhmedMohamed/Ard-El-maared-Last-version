import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/real_estates_model/get_all_real_estates_model.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RealEstateListViewBuilding extends StatelessWidget {
  const RealEstateListViewBuilding({
    super.key,
    required this.realEstate,
     this.isShown,
  });
  final RealEstateResponseModel realEstate;
  final bool? isShown;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isShown ?? true) ...[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: SearchAppBar(
              readOnly: true,
              onTap: () {
                GoRouter.of(context).push(AppRouter.searchRealEstatesScreen);
              },
              hintText: "هل تبحث عن شئ معين ؟",
              isShownSuffixIcon: const SizedBox(),
            ),
          ),
          SizedBox(height: 30.h),
        ],

        Container(
          height: screenWidth > 800 ? 350.h : 280.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              CachedNetworkImage(
                width: double.infinity,

                fit: BoxFit.cover,
                imageUrl: realEstate.mainImageUrl ?? "",
                imageBuilder: (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                placeholder: (context, url) => Skeletonizer(
                  enabled: true,
                  child: SizedBox(
                    height: 275.h,
                    width: double.infinity,
                    child: Image.asset(Assets.imagesShoes, fit: BoxFit.fill),
                  ),
                ),
                errorWidget: (context, url, error) =>
                    const Center(child: Icon(Icons.error)),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      realEstate.title ?? "",
                      style: AppStyle.styleRegular15(context).copyWith(
                        color: const Color(0xFF3F3D56),
                        fontFamily: "Almarai",
                      ),
                      // textDirection: TextDirection.ltr
                      // ,
                    ),
                  ),

                  // SizedBox(width: 20.w),
                ],
              ),

              SizedBox(height: 8.h),

              Row(
                children: [
                  Text(
                    "${realEstate.details?.rooms} غرف",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontFamily: "Almarai",
                      color: const Color(0xFF6C6C89),
                    ),
                  ),
                  SizedBox(width: 5.w),

                  Container(
                    width: 1.w,
                    height: 12.h,
                    color: const Color(0xFF6C6C89),
                  ),

                  SizedBox(width: 5.w),
                  Text(
                    "${realEstate.details?.area} م",
                    style: AppStyle.styleRegular14(context).copyWith(
                      color: const Color(0xFF6C6C89),
                      fontFamily: "Almarai",
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              Text(
                "${realEstate.price} د .ك",
                style: AppStyle.styleRegular16(context).copyWith(
                  color: AppColors.accentBlue,
                  fontWeight: FontWeight.w700,
                  fontFamily: "Almarai",
                ),
              ),

              SizedBox(height: 5.h),
            ],
          ),
        ),
      ],
    );
  }
}
