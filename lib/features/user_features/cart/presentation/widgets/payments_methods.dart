import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/payments_check_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentsMethodsWidget extends StatefulWidget {
  const PaymentsMethodsWidget({super.key, required this.screenWidth});
  final double screenWidth;

  @override
  State<PaymentsMethodsWidget> createState() => _PaymentsMethodsWidgetState();
}

class _PaymentsMethodsWidgetState extends State<PaymentsMethodsWidget> {
  int selectedMethodIndex = -1;

  List<PaymentsCheckModel> paymentMethods = [
    PaymentsCheckModel(method: "بطاقة ائتمان", image: Assets.imagesVisa, imageWidth: 30.w, imageHeight: 30.h ),
    PaymentsCheckModel(method: "STC PAY", image: Assets.imagesStcPay , imageWidth: 38.w, imageHeight: 28.h),
    PaymentsCheckModel(method: "نقدي", image: Assets.imagesNakdy , imageWidth: 38.w, imageHeight: 28.h),
  ];
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "الدفع بواسطة",
              style: AppStyle.styleSemiBold16(
                context,
              ).copyWith(color: Colors.black),
            ),

            SizedBox(height: 15.h),

            Column(
              children: List.generate(3, (index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: CustomElevatedButtonWithoutGradient(
                    verticalPadding: 12.h,
                    raduis: 12.r,
                    elevation: 0,
                    borderColor: selectedMethodIndex == index
                        ? AppColors.accentBlue
                        : const Color(0xFFD9D9D9),
                    backgroundColor: selectedMethodIndex == index
                        ? AppColors.accentBlue.withAlpha(30)
                        : Colors.white,
                    child: Row(
                      children: [
                        Image.asset(
                          width: paymentMethods[index].imageWidth,
                          height: paymentMethods[index].imageHeight,
                          paymentMethods[index].image,
                          fit: BoxFit.contain,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          paymentMethods[index].method,
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: Colors.black),
                        ),
                      ],
                    ),
                    onPressed: () {
                      setState(() {
                        selectedMethodIndex = index;
                      });
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
