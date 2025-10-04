import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class ReviewContainer extends StatelessWidget {
  final String userName;
  final String reviewText;
  final DateTime reviewDate;
  final int rating;

  const ReviewContainer({
    super.key,
    required this.userName,
    required this.reviewText,
    required this.reviewDate,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
       
        border: Border.all(color: const Color(0xFFE4E4E4), width: 1.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with name, date and profile icon
          Row(
             
            children: [
              Container(
                width: 32.w,
                height: 32.h,
                decoration: const BoxDecoration(
                  color: Color(0xFFD9D9D9),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, color: Colors.black, size: 18.sp),
              ),

              SizedBox(width: 8.w),
              Text(
                '$userName - ${DateFormat('MMM dd, yyyy').format(reviewDate)}',
                style: AppStyle.styleRegular13(context).copyWith(
                  fontWeight: FontWeight.w400,
                  color: const Color(0XFF454545),
                  fontFamily: "Cairo",
                )
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // Review text
          Text(
            overflow: TextOverflow.ellipsis,
            maxLines: 4,
            reviewText.replaceAll(RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true), ''),
            style: AppStyle.styleRegular13(context).copyWith(
              fontWeight: FontWeight.w500,
              color: const Color(0XFF1B1B1B),
            )
          ),

          SizedBox(height: 8.h),

          // Star rating
          Row(
            children: List.generate(5, (index) {
              return Icon(
                Icons.star,
                color: index < rating
                    ? const Color(0xFFFFB400)
                    : Colors.grey[300],
                size: 20.sp,
              );
            }),
          ),
        ],
      ),
    );
  }
}