import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/logic/competitions_cubit/competitions_cubit.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/competitions_skeletonizer.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/competitions_widgets.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/empty_competitions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CompetitionsScreen extends StatefulWidget {
  const CompetitionsScreen({super.key});

  @override
  State<CompetitionsScreen> createState() => _CompetitionsScreenState();
}

class _CompetitionsScreenState extends State<CompetitionsScreen> {

  @override
  void initState() {
    context.read<CompetitionsCubit>().getCompetitions();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),

      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "مسابقات أرض المعارض",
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

          SliverToBoxAdapter(child: SizedBox(height: 10.h)),

          // SliverToBoxAdapter(
          //   child: Image.asset(
          //     Assets.imagesCompetitionsFeature,
          //     fit: BoxFit.cover,
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: Text(
          //       "احدث المسابقات",
          //       style: AppStyle.styleBold20(context).copyWith(
          //         color: Colors.black,
          //         fontFamily: "Almarai",
          //         fontWeight: FontWeight.w700,
          //       ),
          //     ),
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 20.h)),
          BlocBuilder<CompetitionsCubit, CompetitionsState>(
            builder: (context, state) {
              if (state is CompetitionsLoading) {
                return CompetitionsSkeletonizer(screenWidth: screenWidth);
              }

              if (state is CompetitionsLoaded) {
                final competitions = state.competitionsList;
                if (competitions.isEmpty) {
                  return const EmptyCompetitions();
                }
                return CompetitionsWidgets(
                  competition: competitions,
                  screenWidth: screenWidth);
              }
              if (state is CompetitionsError) {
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
                            context.read<CompetitionsCubit>().getCompetitions();
                          },
                          child: Text(
                            'Retry',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return const SliverToBoxAdapter(child: SizedBox());
            },
          ),
        ],
      ),
    );
  }
}
