import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MagazineScreen extends StatelessWidget {
  const MagazineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const SizedBox(),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ],
        title: Text(
          'المجلة',
          style: AppStyle.styleRegular16(
            context,
          ).copyWith(color: Colors.black, fontFamily: "Almarai"),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Text(
                'مجلة أرض المعارض',
                textAlign: TextAlign.center,
                style: AppStyle.styleBold20(context).copyWith(
                  color: const Color(0xFF3F3D56),
                  fontWeight: FontWeight.w600,
                  fontFamily: "Almarai",
                ),
              ),

              const SizedBox(height: 30),

              Image.asset(
                fit: BoxFit.contain,
                Assets.imagesMagazineScreenPhoto),

              const SizedBox(height: 30),

              Text(
               "أرض المعارض تتألق… وأنت مدعو لتكون جزءًا من الحدث!",

                style: AppStyle.styleRegular16(
                  context,
                ).copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.accentBlue, fontFamily: "Almarai"),
              ),

              const SizedBox(height: 10),

              // التاريخ
              const Text(
                '1 يونيو 2024',
                style: TextStyle(
                  fontFamily: 'Almarai',
                  fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 20),

              Text(
                'أبرز الأحداث الجارية',
                style: AppStyle.styleRegular18(context).copyWith(
                  color: const Color(0xFF3F3D56),
                  fontWeight: FontWeight.w700,
                  fontFamily: "Almarai",
                ),
              ),

              const SizedBox(height: 15),

              // النص الطويل
              Text(
                'هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.\n\nهذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.\n\nهذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.',

                style: AppStyle.styleRegular16(context).copyWith(
                  color: const Color(0xFF6C6C89),
                  fontWeight: FontWeight.w400,
                  fontFamily: "Almarai",
                ),
              ),

              const SizedBox(height: 20),

              FittedBox(
                child: Text(
                  " معرض الإبداع الفني – اكتشف مواهب جديدة",

                  style: AppStyle.styleRegular18(context).copyWith(
                    color: const Color(0xFF3F3D56),
                    fontWeight: FontWeight.w700,
                    fontFamily: "Almarai",
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'المساحة لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.\n\nالمساحة لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.\n\nالمساحة لقد تم توليد هذا النص من مولد النص العربى.',

                style: AppStyle.styleRegular16(context).copyWith(
                  color: const Color(0xFF6C6C89),
                  fontWeight: FontWeight.w400,
                  fontFamily: "Almarai",
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
