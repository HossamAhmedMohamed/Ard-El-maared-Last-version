import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/register_cubit/merchant_register_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class StoreTrialTypesScreen extends StatefulWidget {
  const StoreTrialTypesScreen({super.key, required this.data});
  final Map<String, dynamic> data;
  @override
  State<StoreTrialTypesScreen> createState() => _StoreTrialTypesScreenState();
}

class _StoreTrialTypesScreenState extends State<StoreTrialTypesScreen> {
  int selectedIndex = -1;

  List<String> trialTypes = [
    "جرب المزايا الكاملة مجانًا لفترة محدودة.\n بعد انتهاء الفترة، يمكنك الترقية لاشتراك مدفوع لمواصلة الاستخدام.  ",

    "اشتراك شهري أو سنوي حسب اختيارك.\n تتضمن جميع المزايا الحصرية والدعم الفني الكامل. \n الأفضل للشركات التي تبحث عن أقصى استفادة من النظام.",
  ];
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
                                color: const Color(0xFFFAFAFA),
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
                                      "3- اختر نوع منصتك 🏬",
                                      style: AppStyle.styleBold22(context),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 30.w,
                                    ),
                                    child: Text(
                                      "اختر المنصة اللي تناسب ميزانيتك وهدفك التجاري، وابدأ البيع بسهولة على أرض المعارض",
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
                                    child: Column(
                                      children: List.generate(2, (index) {
                                        return Padding(
                                          padding: EdgeInsets.only(
                                            bottom: 30.h,
                                          ),
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                selectedIndex = index;
                                              });
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 10.w,
                                                vertical: 10.h,
                                              ),
                                              decoration: BoxDecoration(
                                                color: selectedIndex == index
                                                    ? const Color(0xFFDEEBFF)
                                                    : Colors.white,

                                                borderRadius:
                                                    BorderRadius.circular(12.r),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Container(
                                                        width: 20.w,
                                                        height: 20.h,
                                                        padding: EdgeInsets.all(
                                                          3.r,
                                                        ),
                                                        decoration: BoxDecoration(
                                                          color: Colors.white,
                                                          shape:
                                                              BoxShape.circle,
                                                          border: Border.all(
                                                            color:
                                                                selectedIndex ==
                                                                    index
                                                                ? AppColors
                                                                      .accentBlue
                                                                : const Color(
                                                                    0xFFD1D1DB,
                                                                  ),
                                                            width: 1.5.w,
                                                          ),
                                                        ),
                                                        child:
                                                            selectedIndex ==
                                                                index
                                                            ? Container(
                                                                width: 18.w,
                                                                height: 18.h,
                                                                decoration: const BoxDecoration(
                                                                  color: AppColors
                                                                      .accentBlue,
                                                                  shape: BoxShape
                                                                      .circle,
                                                                ),
                                                              )
                                                            : const SizedBox(),
                                                      ),

                                                      SizedBox(width: 15.w),

                                                      Text(
                                                        index == 0
                                                            ? "منصة تجريبية"
                                                            : "منصة مدفوعة",
                                                        style:
                                                            AppStyle.styleSemiBold20(
                                                              context,
                                                            ).copyWith(
                                                              color:
                                                                  Colors.black,
                                                              fontFamily:
                                                                  "IBM Plex Sans Arabic",
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                            ),
                                                      ),
                                                    ],
                                                  ),

                                                  SizedBox(height: 10.h),

                                                  Text(
                                                    trialTypes[index],
                                                    style:
                                                        AppStyle.styleRegular14(
                                                          context,
                                                        ).copyWith(
                                                          color: const Color(
                                                            0xFF6C6C89,
                                                          ),
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                  SizedBox(height: 20.h),

                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20.w,
                                      vertical: 20.h,
                                    ),
                                    child: Column(
                                      children: [
                                        BlocConsumer<
                                          MerchantRegisterCubit,
                                          MerchantRegisterState
                                        >(
                                          listener: (context, state) {
                                            if (state
                                                is MerchantRegisterSuccess) {
                                              GoRouter.of(context).go(
                                                AppRouter
                                                    .merchantCreateStore,
                                              );
                                            }

                                            if (state
                                                is MerchantRegisterError) {
                                              Fluttertoast.showToast(
                                                msg: state.error.message,
                                                gravity: ToastGravity.TOP,
                                                backgroundColor: Colors.red,
                                                textColor: Colors.white,
                                                fontSize: 16.sp,
                                              );
                                            }
                                          },
                                          builder: (context, state) {
                                            return AnimatedOpacity(
                                              opacity: selectedIndex != -1
                                                  ? 1.0
                                                  : 0.6,
                                              duration: const Duration(
                                                milliseconds: 300,
                                              ),
                                              child: CustomElevatedButton(
                                                verticalPadding: 12.h,
                                                gradient: const LinearGradient(
                                                  colors: [
                                                    AppColors.accentBlue,
                                                    AppColors.accentBlue,
                                                  ],
                                                ),
                                                onPressed:
                                                    selectedIndex == -1 ||
                                                        state
                                                            is MerchantRegisterLoading
                                                    ? () {}
                                                    : () {
                                                        context.read<MerchantRegisterCubit>().registerMerchant({
                                                          "name": widget
                                                              .data["firstPage"]["name"],
                                                          "email": widget
                                                              .data["firstPage"]["email"],
                                                          "phone": widget
                                                              .data["firstPage"]["phone"],
                                                          "password": widget
                                                              .data["firstPage"]["password"],
                                                          "confirmPassword": widget
                                                              .data["firstPage"]["confirmPassword"],
                                                          "countryCode": widget
                                                              .data["firstPage"]["countryCode"],
                                                          "cityCode": widget
                                                              .data["firstPage"]["state"],
                                                          "shippingProviderId":
                                                              widget
                                                                  .data["companyId"],
                                                          "subscriptionPlan":
                                                              selectedIndex == 0
                                                              ? "trial"
                                                              : "paid",
                                                        });
                                                      },
                                                child:
                                                    state
                                                        is MerchantRegisterLoading
                                                    ? SizedBox(
                                                        height: 20.h,
                                                        width: 20.w,
                                                        child:
                                                            const CircularProgressIndicator(
                                                              color: AppColors
                                                                  .white,
                                                            ),
                                                      )
                                                    : Text(
                                                        "ارسال بياناتك",
                                                        style:
                                                            AppStyle.styleSemiBold20(
                                                              context,
                                                            ).copyWith(
                                                              color: AppColors
                                                                  .white,
                                                            ),
                                                      ),
                                              ),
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
                                                color: const Color(0xFF6C6C89),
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
