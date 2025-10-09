import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/profile_merchant/presentation/widgets/center_of_help_widget.dart';
import 'package:ardualmuearid/features/merchant_features/profile_merchant/presentation/widgets/my_profile_merchant_info.dart';
import 'package:ardualmuearid/features/merchant_features/profile_merchant/presentation/widgets/settings_info.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/profile_promoter/presentation/widgets/my_profile_promoter_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PromoterProfileScreen extends StatelessWidget {
  const PromoterProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          title: Text(
            "حسابي",
            style: AppStyle.styleRegular16(context).copyWith(
              fontWeight: FontWeight.w500,
              color: const Color(0xFF3F3D56),
            ),
          ),

          leading: const SizedBox(),
          actions: const [],
        ),

        SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        const MyProfilePromoterInfo(),

        SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        const SettingMerchantInfo(),


        SliverToBoxAdapter(child: SizedBox(height: 30.h)),


        const CenterOfHelpWidget(),


          SliverToBoxAdapter(
          child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
        ),

      ],
    );
  }
}