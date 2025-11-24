import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/logic/cubit/get_auctions_cubit.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/auction_sliver_grid_building.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AuctionScreen extends StatefulWidget {
  const AuctionScreen({super.key});

  @override
  State<AuctionScreen> createState() => _AuctionScreenState();
}

class _AuctionScreenState extends State<AuctionScreen> {
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    context.read<GetAuctionsCubit>().getAuctions();
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    final cubit = context.read<GetAuctionsCubit>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (cubit.hasMore && !cubit.isLoadingMore && !cubit.hasLoadMoreError) {
        cubit.getAuctions(isLoadMore: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "مزادات أرض المعارض",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF3F3D56),
              ),
            ),

            leading: const SizedBox(),
            actions: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: Icon(
                  Icons.arrow_forward,
                  color: const Color(0xFF292D32),
                  size: 24.sp,
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "المزادات",
                        style: AppStyle.styleBold24(context).copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      // Row(
                      //   children: [
                      //     Container(
                      //       height: 35.h,
                      //       padding: EdgeInsets.symmetric(horizontal: 10.w),
                      //       decoration: BoxDecoration(
                      //         color: Colors.white,
                      //         border: Border.all(
                      //           color: const Color(0xFF6C6C89),
                      //           width: 1.w,
                      //         ),
                      //         borderRadius: BorderRadius.circular(10.r),
                      //       ),
                      //       child: Row(
                      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //         children: [
                      //           SvgPicture.asset(
                      //             Assets.imagesSort,
                      //             width: 16.w,
                      //             height: 16.h,
                      //             fit: BoxFit.contain,
                      //           ),

                      //           SizedBox(width: 5.w),

                      //           Text(
                      //             "ترتيب",
                      //             style: AppStyle.styleRegular12(context)
                      //                 .copyWith(
                      //                   fontFamily: "IBM Plex Sans Arabic",
                      //                   fontWeight: FontWeight.w400,
                      //                   color: const Color(0xFF6C6C89),
                      //                 ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),

                      //     SizedBox(width: 15.w),

                      //     Container(
                      //       height: 35.h,
                      //       padding: EdgeInsets.symmetric(horizontal: 10.w),
                      //       decoration: BoxDecoration(
                      //         color: Colors.white,
                      //         border: Border.all(
                      //           color: const Color(0xFF6C6C89),
                      //           width: 1.w,
                      //         ),
                      //         borderRadius: BorderRadius.circular(10.r),
                      //       ),
                      //       child: Row(
                      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //         children: [
                      //           SvgPicture.asset(
                      //             Assets.imagesFilter,
                      //             width: 19.w,
                      //             height: 19.h,
                      //             fit: BoxFit.contain,
                      //           ),

                      //           SizedBox(width: 5.w),

                      //           Text(
                      //             "تصنيف",
                      //             style: AppStyle.styleRegular12(context)
                      //                 .copyWith(
                      //                   fontFamily: "IBM Plex Sans Arabic",
                      //                   fontWeight: FontWeight.w400,
                      //                   color: const Color(0xFF6C6C89),
                      //                 ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),

                  // SizedBox(height: 25.h),

                  // Text(
                  //   "علي وشك الانتهاء !",
                  //   style: AppStyle.styleBold20(context).copyWith(
                  //     color: const Color(0xFFD80027),
                  //     fontWeight: FontWeight.w500,
                  //   ),
                  // ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            sliver: AuctionSliverGridViewBuilding(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
               
            ),
          ),

          // SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: Text(
          //       "الاكثر رواجاً",
          //       style: AppStyle.styleBold20(context).copyWith(
          //         color: AppColors.accentBlue,
          //         fontWeight: FontWeight.w500,
          //       ),
          //     ),
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          // SliverPadding(
          //   padding: EdgeInsets.symmetric(horizontal: 15.w),
          //   sliver: AuctionSliverGridViewBuilding(
          //     screenWidth: screenWidth,
          //     screenHeight: screenHeight,
          //     containerTimerColor: const Color(0xFF008000),
          //   ),
          // ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),
        ],
      ),
    );
  }
}
