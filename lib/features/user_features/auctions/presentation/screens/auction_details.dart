// import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
// import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
// import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
// import 'package:ardualmuearid/config/widgets/rating_data.dart';
// import 'package:ardualmuearid/config/widgets/rating_widget.dart';
// import 'package:ardualmuearid/config/widgets/review_container.dart';
// import 'package:ardualmuearid/core/utils/app_colors.dart';
// import 'package:ardualmuearid/core/utils/app_images.dart';
// import 'package:ardualmuearid/core/utils/app_style.dart';
// import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/auction_left_info.dart';
// import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/auction_right_info.dart';
// import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/provide_auction_bottom_sheet_widget.dart';
// import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/timer_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';

// class AuctionDetails extends StatefulWidget {
//   const AuctionDetails({super.key});

//   @override
//   State<AuctionDetails> createState() => _AuctionDetailsState();
// }

// class _AuctionDetailsState extends State<AuctionDetails> {
//   final pageController = PageController();
//   int currentIndex = 0;

//   @override
//   void dispose() {
//     pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAFAFA),
//       resizeToAvoidBottomInset: false,
//       body: CustomScrollView(
//         slivers: [
//           CustomSliverAppBar(
//             appBarHeight: 60.h,
//             title: Text(
//               "تفاصيل المنتج",
//               style: AppStyle.styleRegular14(context).copyWith(
//                 fontWeight: FontWeight.w500,
//                 color: const Color(0xFF3F3D56),
//               ),
//             ),

//             leading: const SizedBox(),
//             actions: [
//               GestureDetector(
//                 onTap: () {
//                   GoRouter.of(context).pop(context);
//                 },
//                 child: Icon(
//                   Icons.arrow_forward,
//                   color: const Color(0xFF292D32),
//                   size: 24.sp,
//                 ),
//               ),
//             ],
//           ),

//           SliverToBoxAdapter(child: SizedBox(height: 20.h)),

//           SliverToBoxAdapter(
//             child: SizedBox(
//               width: double.infinity,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 15.w),
//                 child: AdvancedTimerContainer(
//                   verticalPadding: 10.h,
//                   title: Text(
//                     "المزاد ينتهي بعد:",
//                     style: AppStyle.styleRegular16(context).copyWith(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   initialDuration: const Duration(
//                     hours: 13,
//                     minutes: 34,
//                     seconds: 2,
//                   ),

//                   onClose: () {
//                     // Handle close
//                   },
//                   backgroundColor: const Color(0xFFFF0004),
//                   textColor: Colors.white,
//                 ),
//               ),
//             ),
//           ),

//           SliverToBoxAdapter(child: SizedBox(height: 20.h)),
//           SliverToBoxAdapter(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   margin: EdgeInsets.symmetric(horizontal: 15.w),
//                   height: 310.h,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.transparent,
//                     borderRadius: BorderRadius.circular(8.r),
//                     border: Border.all(
//                       color: const Color(0xFFDEDEDE),
//                       width: 1.w,
//                     ),
//                   ),
//                   child: Stack(
//                     children: [
//                       PageView.builder(
//                         controller: pageController,
//                         onPageChanged: (index) {
//                           setState(() {
//                             currentIndex = index;
//                           });
//                         },
//                         itemCount: 3,
//                         itemBuilder: (context, index) {
//                           return Image.asset(
//                             Assets.imagesSmartWatch,

//                             fit: BoxFit.contain,
//                           );
//                         },
//                       ),

//                       Positioned(
//                         left: 20.w,
//                         top: 8.h,
//                         child: InkWell(
//                           onTap: () {},
//                           child: Container(
//                             width: 31.w,
//                             height: 31.h,
//                             padding: EdgeInsets.all(3.r),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               shape: BoxShape.circle,
//                               border: Border.all(
//                                 color: const Color(0xFFD1D1DB),
//                                 width: 1.w,
//                               ),
//                             ),
//                             child: Center(
//                               child: SvgPicture.asset(
//                                 Assets.imagesNewwwInactiveHeart,
//                                 width: 20.w,
//                                 height: 20.h,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),

//                       Positioned(
//                         right: 6.w,
//                         bottom: 15.h,
//                         child: SvgPicture.asset(
//                           Assets.imagesShare,
//                           width: 60.w,
//                           height: 60.h,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: 10.h),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: List.generate(
//                     3,
//                     (index) => Container(
//                       margin: EdgeInsets.symmetric(horizontal: 2.w),
//                       width: currentIndex == index ? 26.w : 7.w,
//                       height: currentIndex == index ? 5.h : 7.h,
//                       decoration: BoxDecoration(
//                         color: currentIndex == index
//                             ? AppColors.accentBlue
//                             : const Color(0xFFD8D8D8),
//                         borderRadius: BorderRadius.circular(4.r),
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 15.w),
//                   child: const Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(child: AuctionRightInfo()),

//                       AuctionLeftInfo(),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: 30.h),

//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 15.w),
//                   child: Align(
//                     alignment: Alignment.centerRight,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "الوصف",
//                           style: AppStyle.styleRegular18(context).copyWith(
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),

//                         SizedBox(height: 10.h),

//                         Text(
//                           "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن",
//                           style: AppStyle.styleRegular14(context).copyWith(
//                             color: const Color(0xFF6C6C89),
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 30.h),

//                 Column(
//                   children: [
//                     Column(
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 15.w),
//                               child: Text(
//                                 "التقييمات والاراء",
//                                 style: AppStyle.styleRegular18(context)
//                                     .copyWith(
//                                       fontWeight: FontWeight.w500,
//                                       color: Colors.black,
//                                     ),
//                               ),
//                             ),

//                             SizedBox(height: 15.h),
//                             Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 15.w),
//                               child: const RatingWidget(
//                                 averageRating: 4.5,
//                                 totalReviews: 85,
//                                 ratings: [
//                                   RatingData(stars: 5, count: 45),
//                                   RatingData(stars: 4, count: 25),
//                                   RatingData(stars: 3, count: 10),
//                                   RatingData(stars: 2, count: 3),
//                                   RatingData(stars: 1, count: 2),
//                                 ],
//                               ),
//                             ),

//                             SizedBox(height: 15.h),

//                             SingleChildScrollView(
//                               scrollDirection: Axis.horizontal,
//                               child: SizedBox(
//                                 height: screenWidth > 800 ? 200.h : 150.h,
//                                 child: Row(
//                                   children: List.generate(
//                                     6,
//                                     (index) => Padding(
//                                       padding: EdgeInsets.only(
//                                         left: 10.w,
//                                         right: index == 0 ? 15.w : 0,
//                                         bottom: 10.h,
//                                       ),
//                                       child: ReviewContainer(
//                                         userName: "نهال",
//                                         reviewText:
//                                             "منتج رائع يستحق الشراء هناك حقيقة مثبتة منذ زمن طويل",
//                                         reviewDate: DateTime.now(),
//                                         rating: 4,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 15.w),
//                               child: CustomTextFormField(
//                                 hintText: "اضف تعليقا",
//                                 suffixIcon: Padding(
//                                   padding: EdgeInsets.all(13.r),
//                                   child: SvgPicture.asset(
//                                     Assets.imagesSendRate,
//                                     width: 20.w,
//                                     height: 20.h,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),

//                         SizedBox(height: 50.h),
//                         Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 15.w),
//                           child: SizedBox(
//                             width: double.infinity,
//                             child: CustomElevatedButtonWithoutGradient(
//                               backgroundColor: AppColors.accentBlue,
//                               elevation: 0,
//                               verticalPadding: 13.h,
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Text(
//                                     'مزايدة الان',
//                                     style: AppStyle.styleSemiBold16(context)
//                                         .copyWith(
//                                           fontWeight: FontWeight.w600,
//                                           color: Colors.white,
//                                         ),
//                                   ),

//                                   SizedBox(width: 8.w),

//                                   SvgPicture.asset(
//                                     Assets.imagesAuctionIcon,
//                                     width: 24.w,
//                                     height: 24.h,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ],
//                               ),
//                               onPressed: () {
//                                 showAuctionBottomSheet(
//                                   context,
//                                   currentPrice: 120.0,
//                                   // onSubmitBid: (bidAmount) {},
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),

//           SliverToBoxAdapter(child: SizedBox(height: 20.h)),

//           SliverToBoxAdapter(
//             child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
//           ),
//         ],
//       ),
//     );
//   }
// }
