import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/platform_merchant/presentation/widgets/charts_widget.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/home_promoter/presentation/widgets/fast_tarweeg_summary.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/logic/promoter_tarweej_product_cubit/promoter_tarwwj_product_cubit.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/widgets/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EarningScreenPromoter extends StatefulWidget {
  const EarningScreenPromoter({super.key});

  @override
  State<EarningScreenPromoter> createState() => _EarningScreenPromoterState();
}

class _EarningScreenPromoterState extends State<EarningScreenPromoter> {

  @override
  void initState() {
    context.read<PromoterTarwwjProductCubit>().getTarweegPromotersReportsEarning();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "الترويج",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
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

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          FastTarweegSummary(
            screenWidth: screenWidth,
           
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

         

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: ChartWidget(screenWidth: screenWidth),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 30.h)),
        ],
      ),
    );
  }
}
