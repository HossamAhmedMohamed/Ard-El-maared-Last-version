import 'package:ardualmuearid/config/widgets/review_container.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/config/widgets/rating_data.dart';
import 'package:ardualmuearid/config/widgets/rating_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PlatformRating extends StatelessWidget {
  const PlatformRating({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              "التقييمات والاراء",
              style: AppStyle.styleSemiBold20(
                context,
              ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
            ),
          ),
          const RatingWidget(
            averageRating: 4.5,
            totalReviews: 85,
            ratings: [
              RatingData(stars: 5, count: 45),
              RatingData(stars: 4, count: 25),
              RatingData(stars: 3, count: 10),
              RatingData(stars: 2, count: 3),
              RatingData(stars: 1, count: 2),
            ],
          ),

          SizedBox(height: 20.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: CustomTextFormField(
              hintText: "اضف تعليقا",
              suffixIcon: Padding(
                padding: EdgeInsets.all(13.r),
                child: SvgPicture.asset(
                  Assets.imagesSendRate,
                  width: 20.w,
                  height: 20.h,
                  
                ),
              ),
            ),
          ),

          SizedBox(height: 20.h),

          Column(
            children: List.generate(
              6,
              (index) => Padding(
                padding: EdgeInsets.only(left: 20.w , right: 20.w , bottom: 10.h),
                child: ReviewContainer(
                  userName: "نهال",
                  reviewText:
                      "منتج رائع يستحق الشراء هناك حقيقة مثبتة منذ زمن طويل",
                  reviewDate: DateTime.now(),
                  rating: 4,
                ),
              ),
            ),
          ),

          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}
