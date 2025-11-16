import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/widgets/helper_privacy_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DocumentRulesScreen extends StatelessWidget {
  const DocumentRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "الشروط ولأحكام",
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

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HelperPrivacyWidget(
                    text: "المقدمة",
                    description:
                        'تحدد هذه الشروط والأحكام ("الاتفاقية") الشروط العامة لاستخدامك لموقع ardualmuearid.com ("الموقع الإلكتروني" أو "الخدمة") وأي من المنتجات والخدمات ذات الصلة (يشار إليها مجتمعة باسم "الخدمات").  هذه الاتفاقية ملزمة قانونيًا بينك ("المستخدم" أو "أنت") وبين مؤسسة أرض المعارض التجارية ("نحن" أو "خاصتنا").  من خلال استخدامك للموقع والخدمات، فإنك تقر بأنك قرأت وفهمت ووافقت على الالتزام بشروط هذه الاتفاقية.  إذا كنت تمثل شركة أو كيانًا قانونيًا آخر، فأنت تقر بأنك تملك الصلاحية القانونية لإلزام هذا الكيان بالاتفاقية.',
                  ),

                  HelperPrivacyWidget(
                    text: " الحسابات والعضوية",
                    description:
                        "عند إنشاء حساب على الموقع، تكون مسؤولاً عن الحفاظ على أمان حسابك وكلمة المرور.تتحمل وحدك المسؤولية عن جميع الأنشطة التي تتم من خلال حسابك.يجب إخطارنا فورًا في حال حدوث أي استخدام غير مصرح به أو خرق أمني.يحق لنا تعليق أو حذف الحساب إذا تم انتهاك أي بند من هذه الاتفاقية أو في حال الإضرار بسمعتنا.في حال حذف الحساب، لا يُسمح لك بإعادة التسجيل بخدماتنا مجددًا.",
                  ),
                  HelperPrivacyWidget(
                    text: "محتوى المستخدم",
                    description:
                        "نحن لا نمتلك المحتوى الذي تقدمه عبر الموقع أثناء استخدام الخدمة.تتحمل كامل المسؤولية عن دقة وشرعية وجودة المحتوى الذي تنشره.يحق لنا مراقبة المحتوى أو حذفه إذا كان مخالفًا لسياساتنا أو ضارًا.تمنحنا ترخيصًا باستخدام المحتوى لأغراض تشغيلية أو تسويقية ضمن حدود القانون.",
                  ),

                  HelperPrivacyWidget(
                    text: " الفواتير والمدفوعات",
                    description:
                        "يجب سداد جميع الرسوم المستحقة وفقًا لسياسات الدفع السارية.يتم تأمين المعاملات عبر SSL والتشفير الرقمي لحماية البيانات.في حال الشك في وجود معاملة عالية المخاطر، قد نطلب إثبات هوية أو كشف حساب بنكي.نحتفظ بحق تعديل الأسعار أو رفض أي طلب وفقًا لتقديرنا.قد نحدّ من الكميات أو نلغي الطلبات بناءً على عنوان العميل أو وسيلة الدفع.",
                  ),
                  HelperPrivacyWidget(
                    text: "دقة المعلومات",
                    description:
                        "قد تحتوي المعلومات على الموقع أحيانًا على أخطاء أو سهو.  نحتفظ بحق تصحيحها أو تحديثها دون إشعار مسبق.  لا نلتزم بتحديث المحتوى بشكل دوري إلا إذا تطلب القانون ذلك.",
                  ),

                  HelperPrivacyWidget(
                    text: " النسخ الاحتياطية",
                    description:
                        "نقوم بإجراء نسخ احتياطية دورية للموقع ومحتواه.  في حال حدوث فقدان للبيانات، سنعمل على استعادة النسخ الاحتياطية لتقليل الأثر ووقت التعطل.",
                  ),
                  HelperPrivacyWidget(
                    text: "الإعلانات",
                    description:
                        "قد يظهر على الموقع محتوى أو عروض ترويجية من جهات خارجية.  أي تعامل أو تواصل بينك وبين المعلنين هو على مسؤوليتك الخاصة، ولا نتحمل أي التزامات ناتجة عنه.",
                  ),

                  HelperPrivacyWidget(
                    text: "التغييرات والتعديلات",
                    description:
                        'نحتفظ بالحق في تعديل هذه الاتفاقية في أي وقت.  سيتم تحديث "تاريخ آخر تعديل" أسفل الصفحة عند حدوث أي تغييرات.  استمرار استخدامك للموقع بعد التعديل يعني موافقتك على النسخة المحدثة.',
                  ),
                  HelperPrivacyWidget(
                    text: " قبول هذه الشروط",
                    description:
                        "باستخدامك للموقع والخدمات، فإنك تؤكد موافقتك على جميع البنود الواردة في هذه الاتفاقية.  إذا كنت لا توافق على أي من الشروط، فيرجى التوقف فورًا عن استخدام الموقع والخدمات.",
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),
        ],
      ),
    );
  }
}
