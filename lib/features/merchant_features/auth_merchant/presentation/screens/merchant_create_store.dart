
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/create_store_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MerchantCreateStore extends StatelessWidget {
  const MerchantCreateStore({super.key});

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
                colorBlendMode: BlendMode.modulate,
              ),
            ),

            // Positioned(
            //   top: 60.h,
            //   left: 20.w,
            //   child: GestureDetector(
            //     onTap: () {
            //       GoRouter.of(context).pop();
            //     },
            //     child: Container(
            //       padding: EdgeInsets.all(8.r),
            //       decoration: const BoxDecoration(
            //         shape: BoxShape.circle,
            //         color: Colors.white,
            //       ),
            //       child: Center(
            //         child: Icon(
            //           Icons.arrow_forward_ios,
            //           color: AppColors.accentDarkBlue,
            //           size: 20.sp,
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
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
                                      "4- ادخل بيانات متجرك 🏬",
                                      style: AppStyle.styleBold22(context),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 30.w,
                                    ),
                                    child: Text(
                                      " أدخل معلومات متجرك أو نشاطك التجاري حتى نتمكّن من مراجعتها وتأكيد هويتك كتاجر.",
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
                                    child: const CreateStoreForm(),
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

