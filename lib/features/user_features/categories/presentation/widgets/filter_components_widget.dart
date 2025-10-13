import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/real_state_filter_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FilterComponentsWidget extends StatefulWidget {
  const FilterComponentsWidget({super.key});

  @override
  State<FilterComponentsWidget> createState() => _FilterComponentsWidgetState();
}

class _FilterComponentsWidgetState extends State<FilterComponentsWidget> {
  List<RealStateFilterModel> filter = [
    RealStateFilterModel(title: "بيت", image: Assets.imagesHouse),
    RealStateFilterModel(title: "شقة", image: Assets.imagesDepartment),
    RealStateFilterModel(title: "عمارة", image: Assets.imagesBuilding),
    RealStateFilterModel(title: "محل", image: Assets.imagesStore),
    RealStateFilterModel(title: "بيت", image: Assets.imagesHouse),
  ];

  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Text(
            "أقسام لعقار الايجار",
            style: AppStyle.styleSemiBold15(context).copyWith(
              fontWeight: FontWeight.w700,
              fontFamily: "Almarai",
              color: const Color(0xFF3F3D56),
            ),
          ),
        ),
        SizedBox(height: 20.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            height: 42.h,

            child: Row(
              children: List.generate(
                filter.length,
                (index) => Padding(
                  padding: EdgeInsets.only(
                    left: 10.w,
                    right: index == 0 ? 15.w : 0.w,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: selectedIndex == index
                            ? const Color(0xFFDEEBFF)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: selectedIndex == index
                              ? AppColors.accentBlue
                              : const Color(0xFFD1D1DB),
                          width: 1.w,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            width: 24.w,
                            height: 24.h,
                            color: selectedIndex == index
                                ? AppColors.accentBlue
                                : const Color(0xFF6C6C89),
                            filter[index].image,
                            fit: BoxFit.contain,
                          ),

                          SizedBox(width: 5.w),

                          Text(
                            filter[index].title,
                            style: AppStyle.styleRegular15(context).copyWith(
                              color: selectedIndex == index
                                  ? AppColors.accentBlue
                                  : const Color(0xFF6C6C89),

                              fontFamily: "Almarai",
                            ),
                          ),
                        ],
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
