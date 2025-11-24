import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/brands_home/brands_home_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrandsListViewBuilding extends StatefulWidget {
  const BrandsListViewBuilding({super.key, required this.brand, this.isShown});
  final BrandResponseModel brand;
  final bool? isShown;

  @override
  State<BrandsListViewBuilding> createState() => _BrandsListViewBuildingState();
}

class _BrandsListViewBuildingState extends State<BrandsListViewBuilding> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: screenWidth > 800 ? 350.h : 280.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: CustomCachedNetworkImage(
              imageUrl: widget.brand.logoUrl ?? "",
              fit: BoxFit.fill,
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
                widget.brand.name ?? "",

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
                widget.brand.description ?? "",

                style: AppStyle.styleRegular14(context).copyWith(
                  color: const Color(0xFF3F3D56),
                  fontFamily: "Almarai",
                ),
                // textDirection: TextDirection.ltr
                // ,
              ),

             

              SizedBox(height: 10.h),
 
            ],
          ),
        ),
      ],
    );
  }
}
