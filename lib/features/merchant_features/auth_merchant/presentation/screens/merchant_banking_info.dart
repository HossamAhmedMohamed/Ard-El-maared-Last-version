import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/setup_merchant_banking_info_cubit/setup_merchant_banking_info_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class MerchantBankingInfo extends StatefulWidget {
  const MerchantBankingInfo({super.key});

  @override
  State<MerchantBankingInfo> createState() => _MerchantBankingInfoState();
}

class _MerchantBankingInfoState extends State<MerchantBankingInfo> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ibanController = TextEditingController();

  @override
  void dispose() {
    bankNameController.dispose();
    accountNumberController.dispose();
    ibanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: screenHeight * 0.22,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFA8D5A8), AppColors.accentDarkBlue],

                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Image.asset(
                Assets.imagesMerchantRegisterTopPhotoRemovebgPreview,
                fit: BoxFit.contain,

                color: Colors.white.withAlpha(150),
                // color: Colors.white.withOpacity(0.55),
                colorBlendMode: BlendMode.modulate,
              ),
            ),

            Positioned(
              top: 60.h,
              left: 20.w,
              child: GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop();
                },
                child: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.accentDarkBlue,
                      size: 20.sp,
                    ),
                  ),
                ),
              ),
            ),

            Positioned.fill(
              top: screenHeight * 0.18,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return CustomScrollView(
                      slivers: [
                        SliverToBoxAdapter(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight,
                            ),
                            child: Container(
                              // width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20.r),
                                  topRight: Radius.circular(20.r),
                                ),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(height: 25.h),

                                  FittedBox(
                                    child: Text(
                                      "5-  ادخل بيانات الحساب البنكي 🏦 ",
                                      style: AppStyle.styleBold22(context),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 30.w,
                                    ),
                                    child: Text(
                                      "أدخل بياناتك البنكية لضمان تحويل أرباحك بأمان وسرعة.",
                                      style: AppStyle.styleRegular14(context)
                                          .copyWith(
                                            color: const Color(0xFF7A7A7A),
                                            fontFamily: "IBM Plex Sans Arabic",
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(height: 30.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20.w,
                                    ),
                                    child: Form(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Email Field
                                          BuildFormLabeled(
                                            controller: bankNameController,
                                            label: "تحديد البنك",
                                            hintText: "اختر البنك",
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'يرجى ادخال اسم البنك';
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(height: 25.h),

                                          BuildFormLabeled(
                                            controller: accountNumberController,
                                            label: "رقم الحساب",
                                            hintText:
                                                "ادخل رقم حسابك  المكون من 16 رقم",
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'يرجى ادخال رقم الحساب';
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(height: 25.h),

                                          BuildFormLabeled(
                                            controller: ibanController,
                                            label: " رقم IBAN",
                                            hintText: "ادخل رقم IBAN",
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'يرجى ادخال رقم IBAN';
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(height: 25.h),

                                          BlocConsumer<
                                            SetupMerchantBankingInfoCubit,
                                            SetupMerchantBankingInfoState
                                          >(
                                            listener: (context, state) {
                                              if (state
                                                  is SetupMerchantBankingInfoSuccess) {
                                                GoRouter.of(context).go(
                                                  AppRouter
                                                      .merchantImagesAndSocialMedia,
                                                );
                                              }

                                              if (state is SetupMerchantBankingInfoError) {
                                                Fluttertoast.showToast(
                                                  msg: state.error.message,
                                                  toastLength:
                                                      Toast.LENGTH_LONG,
                                                  gravity:
                                                      ToastGravity.TOP,
                                                  backgroundColor:
                                                      Colors.red,
                                                  textColor: Colors.white,
                                                );
                                              }
                                            },
                                            builder: (context, state) {
                                              return CustomElevatedButton(
                                                verticalPadding: 12.h,
                                                gradient: const LinearGradient(
                                                  colors: [
                                                    AppColors.accentBlue,
                                                    AppColors.accentBlue,
                                                  ],
                                                ),
                                                child:
                                                    state
                                                        is SetupMerchantBankingInfoLoading
                                                    ? SizedBox(
                                                        width: 20.w,
                                                        height: 20.h,
                                                        child:
                                                            const CircularProgressIndicator(
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                      )
                                                    : Row(
                                                        children: [
                                                          Text(
                                                            "الخطوة التالي",
                                                            style:
                                                                AppStyle.styleSemiBold20(
                                                                  context,
                                                                ).copyWith(
                                                                  color:
                                                                      AppColors
                                                                          .white,
                                                                ),
                                                          ),
                                                          SizedBox(width: 10.w),
                                                          Icon(
                                                            color: Colors.white,
                                                            Icons
                                                                .arrow_forward_ios,
                                                            size: 20.sp,
                                                          ),
                                                        ],
                                                      ),
                                                onPressed: () {
                                                  GoRouter.of(context).push(
                                                    AppRouter
                                                        .chooseDeliveryCompanyScreen,
                                                  );
                                                },
                                              );
                                            },
                                          ),

                                          SizedBox(height: 25.h),

                                          CustomElevatedButton(
                                            verticalPadding: 12.h,
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFFE3E3E3),
                                                Color(0xFFE3E3E3),
                                              ],
                                            ),
                                            child: Row(
                                              children: [
                                                Text(
                                                  "الخطوة السابقة",
                                                  style:
                                                      AppStyle.styleSemiBold20(
                                                        context,
                                                      ).copyWith(
                                                        color: const Color(
                                                          0xFF6C6C89,
                                                        ),
                                                      ),
                                                ),
                                                SizedBox(width: 10.w),
                                                Icon(
                                                  color: const Color(
                                                    0xFF6C6C89,
                                                  ),
                                                  Icons.arrow_back_ios,
                                                  size: 20.sp,
                                                ),
                                              ],
                                            ),
                                            onPressed: () {
                                              GoRouter.of(context).pop();
                                            },
                                          ),

                                          SizedBox(height: 20.h),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SliverToBoxAdapter(
                          child: SizedBox(
                            height: MediaQuery.of(context).viewInsets.bottom,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
