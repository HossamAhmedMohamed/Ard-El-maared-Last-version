import 'package:ardualmuearid/config/widgets/rating_data.dart';
import 'package:ardualmuearid/config/widgets/rating_widget.dart';
import 'package:ardualmuearid/config/widgets/review_container.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PeopleRatesWidget extends StatelessWidget {
  const PeopleRatesWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Text(
            "التقييم والاراء",
            style: AppStyle.styleBold24(context).copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.accentBlue,
            ),
          ),
        ),
    
        SizedBox(height: 25.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: const RatingWidget(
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
        ),
    
        SizedBox(height: 10.h),
    
        Column(
          children: List.generate(
            4,
            (index) => Padding(
              padding: EdgeInsets.only(
                left: 15.w,
                right: 15.w,
                bottom: 10.h,
              ),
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
      ],
    );
  }
}