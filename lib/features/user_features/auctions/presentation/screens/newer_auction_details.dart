import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/models/get_auction_model.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/auction_details_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class NewerAuctionDetails extends StatelessWidget {
  const NewerAuctionDetails({super.key,required this.auction});
  final GetAuctionModel auction;
  @override
 

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "تفاصيل الاعلان",
              style: AppStyle.styleRegular16(
                context,
              ).copyWith(
                  fontWeight: FontWeight.w600,
                fontFamily: "Almarai", color: const Color(0xFF3F3D56)),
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

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

         AuctionDetailsItemWidget(
                  auction: auction,
                ),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
