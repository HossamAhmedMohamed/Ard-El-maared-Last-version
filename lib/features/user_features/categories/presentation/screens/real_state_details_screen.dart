import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/rea_estates_details_cubit/real_estates_details_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_details_skeletonizer.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estates_details_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RealStateDetailsScreen extends StatefulWidget {
  const RealStateDetailsScreen({super.key, required this.estateId});
  final String estateId;
  @override
  State<RealStateDetailsScreen> createState() => _RealStateDetailsScreenState();
}

class _RealStateDetailsScreenState extends State<RealStateDetailsScreen> {
  @override
  void initState() {
    context.read<RealEstatesDetailsCubit>().getRealEstateDetails(
      id: widget.estateId,
    );
    super.initState();
  }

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
              "تفاصيل العقار",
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

          BlocBuilder<RealEstatesDetailsCubit, RealEstatesDetailsState>(
            builder: (context, state) {
              if (state is RealEstatesDetailsLoading) {
                return const RealEstateDetailsSkeletonizer();
              }

              if (state is RealEstatesDetailsLoaded) {
                final realEstateDetailsItem = state.realEstateDetailsItem;
                return  RealEstateDetailsItemWidget(
                  realEstate: realEstateDetailsItem,
                );
              }

              if (state is RealEstatesDetailsError) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(state.error.icon, color: Colors.red, size: 50),
                  
                        SizedBox(height: 20.h),
                        Text(
                          state.error.message,
                          style: TextStyle(fontSize: 16.sp, color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                  
                        SizedBox(height: 10.h),
                  
                        ElevatedButton(
                          onPressed: () {
                            context
                                .read<RealEstatesDetailsCubit>()
                                .getRealEstateDetails(id: widget.estateId);
                          },
                          child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return SliverToBoxAdapter(child: Container());
            },
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
