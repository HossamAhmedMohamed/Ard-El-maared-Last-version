import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CouponCodeWidget extends StatefulWidget {
  const CouponCodeWidget({super.key});

  @override
  State<CouponCodeWidget> createState() => _CouponCodeWidgetState();
}

class _CouponCodeWidgetState extends State<CouponCodeWidget> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "كود الخصم",
          style: AppStyle.styleSemiBold16(
            context,
          ).copyWith(color: Colors.black),
        ),

        SizedBox(height: 10.h),

        Row(
          children: [
            Expanded(
              flex: 3,
              child: SizedBox(
                child: CustomTextFormField(
                  hintText: "كود الخصم",
                  controller: controller,
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: CustomElevatedButtonWithoutGradient(
                elevation: 0,
                backgroundColor: AppColors.white,
                borderColor: AppColors.accentBlue,

                verticalPadding: 10.h,
                horizontalPadding: 4.w,
                child: FittedBox(
                  child: Text(
                    "تأكيد",
                    style: AppStyle.styleRegular16(
                      context,
                    ).copyWith(color: AppColors.accentBlue),
                  ),
                ),
                onPressed: () {
                  if (controller.text.isEmpty) {
                    Fluttertoast.showToast(
                      msg: "ادخل كود الخصم",
                      gravity: ToastGravity.TOP,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.sp,
                    );
                  } else {
                    Fluttertoast.showToast(
                      msg: "كود الخصم غير صحيح",
                      gravity: ToastGravity.TOP,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.sp,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
