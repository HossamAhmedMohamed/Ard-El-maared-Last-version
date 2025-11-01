import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/config/widgets/rating_data.dart';
import 'package:ardualmuearid/config/widgets/rating_widget.dart';
import 'package:ardualmuearid/config/widgets/review_container.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProductIdRatings extends StatelessWidget {
  const ProductIdRatings({
    super.key,
    required this.screenWidth,
  });

  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 10.w,
        right: 10.w,
        top: 10.h,
        bottom: 20.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "التقييم والاراء",
            style: AppStyle.styleSemiBold20(context).copyWith(
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
    
          SizedBox(height: 15.h),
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
    
          SizedBox(height: 10.h),
    
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              height: screenWidth > 800 ? 200.h : 150.h,
              child: Row(
                children: List.generate(
                  6,
                  (index) => Padding(
                    padding: EdgeInsets.only(
                      left: 10.w,
                      right: 0.w,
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
            ),
          ),
          CustomTextFormField(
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
        ],
      ),
    );
  }
}

