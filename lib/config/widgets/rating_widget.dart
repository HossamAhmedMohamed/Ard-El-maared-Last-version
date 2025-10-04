import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/config/widgets/rating_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RatingWidget extends StatelessWidget {
  final double averageRating;
  final List<RatingData> ratings;
  final int totalReviews;
  final double maxRating;

  const RatingWidget({
    super.key,
    required this.averageRating,
    required this.ratings,
    required this.totalReviews,
    this.maxRating = 5.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withAlpha(0.05),
        //     blurRadius: 10.r,
        //     offset: Offset(0, 2.h),
        //   ),
        // ],
      ),
      child: Row(
         
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 24.w),
                  SizedBox(width: 8.w),
                  Text(
                    averageRating.toStringAsFixed(1),
                    style: AppStyle.styleSemiBold20(context).copyWith(
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF232323),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Text(
                '($totalReviews تقييمات)',
                style: AppStyle.styleRegular12(context).copyWith(
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF454545),
                ),
              ),
            ],
          ),

          SizedBox(width: 50.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: ratings
                  .map((rating) => _buildRatingBar(rating, context))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBar(RatingData rating, BuildContext context) {
    final percentage = totalReviews > 0 ? rating.count / totalReviews : 0.0;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Text(
            rating.stars.toString(),
            style: AppStyle.styleRegular11(
              context,
            ).copyWith(color: const Color(0xFF1B1B1B)),
            textAlign: TextAlign.center,
          ),

          SizedBox(width: 8.w),
          Expanded(child: _buildProgressBar(percentage)),
         
        ],
      ),
    );
  }

  Widget _buildProgressBar(double percentage) {
    return Container(
      height: 6.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        color: Colors.grey[200],
      ),
      child: Align(
        alignment: Alignment.topRight,
        child: FractionallySizedBox(
          widthFactor: percentage,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              color: const Color(0xFF1851D5),
            ),
          ),
        ),
      ),
    );
  }
}
