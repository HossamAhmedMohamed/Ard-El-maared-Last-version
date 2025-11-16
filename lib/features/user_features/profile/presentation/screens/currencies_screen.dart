import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CurrencyInfo {
  final String countryName;
  final String currencyName;
  final String currencyCode;

  CurrencyInfo({
    required this.countryName,
    required this.currencyName,
    required this.currencyCode,
  });
}

class CurrenciesScreen extends StatelessWidget {
  const CurrenciesScreen({super.key});

  static List<CurrencyInfo> arabCurrencies = [
    CurrencyInfo(
      countryName: 'المملكة العربية السعودية',
      currencyName: 'ريال سعودي',
      currencyCode: 'SAR',
    ),
    CurrencyInfo(
      countryName: 'الإمارات العربية المتحدة',
      currencyName: 'درهم إماراتي',
      currencyCode: 'AED',
    ),
    CurrencyInfo(
      countryName: 'مصر',
      currencyName: 'جنيه مصري',
      currencyCode: 'EGP',
    ),
    CurrencyInfo(
      countryName: 'الكويت',
      currencyName: 'دينار كويتي',
      currencyCode: 'KWD',
    ),
    CurrencyInfo(
      countryName: 'قطر',
      currencyName: 'ريال قطري',
      currencyCode: 'QAR',
    ),
    CurrencyInfo(
      countryName: 'البحرين',
      currencyName: 'دينار بحريني',
      currencyCode: 'BHD',
    ),
    CurrencyInfo(
      countryName: 'سلطنة عمان',
      currencyName: 'ريال عماني',
      currencyCode: 'OMR',
    ),
    CurrencyInfo(
      countryName: 'الأردن',
      currencyName: 'دينار أردني',
      currencyCode: 'JOD',
    ),
    CurrencyInfo(
      countryName: 'لبنان',
      currencyName: 'ليرة لبنانية',
      currencyCode: 'LBP',
    ),
    CurrencyInfo(
      countryName: 'سوريا',
      currencyName: 'ليرة سورية',
      currencyCode: 'SYP',
    ),
    CurrencyInfo(
      countryName: 'العراق',
      currencyName: 'دينار عراقي',
      currencyCode: 'IQD',
    ),
    CurrencyInfo(
      countryName: 'اليمن',
      currencyName: 'ريال يمني',
      currencyCode: 'YER',
    ),
    CurrencyInfo(
      countryName: 'فلسطين',
      currencyName: 'متعدد (دينار أردني، شيكل إسرائيلي)',
      currencyCode: 'JOD/ILS',
    ),
    CurrencyInfo(
      countryName: 'المغرب',
      currencyName: 'درهم مغربي',
      currencyCode: 'MAD',
    ),
    CurrencyInfo(
      countryName: 'الجزائر',
      currencyName: 'دينار جزائري',
      currencyCode: 'DZD',
    ),
    CurrencyInfo(
      countryName: 'تونس',
      currencyName: 'دينار تونسي',
      currencyCode: 'TND',
    ),
    CurrencyInfo(
      countryName: 'ليبيا',
      currencyName: 'دينار ليبي',
      currencyCode: 'LYD',
    ),
    CurrencyInfo(
      countryName: 'السودان',
      currencyName: 'جنيه سوداني',
      currencyCode: 'SDG',
    ),
    CurrencyInfo(
      countryName: 'موريتانيا',
      currencyName: 'أوقية موريتانية',
      currencyCode: 'MRU',
    ),
    CurrencyInfo(
      countryName: 'الصومال',
      currencyName: 'شلن صومالي',
      currencyCode: 'SOS',
    ),
    CurrencyInfo(
      countryName: 'جيبوتي',
      currencyName: 'فرنك جيبوتي',
      currencyCode: 'DJF',
    ),
    CurrencyInfo(
      countryName: 'جزر القمر',
      currencyName: 'فرنك قمري',
      currencyCode: 'KMF',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "العملات",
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
                  GoRouter.of(context).pop();
                },

                child: Icon(
                  Icons.arrow_forward,
                  color: const Color(0xFF292D32),
                  size: 24.sp,
                ),
              ),
            ],
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final currency = arabCurrencies[index];
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                child: GestureDetector(
                  onTap: () async {
                    await sl<SecureCacheHelper>().saveData(
                      key: "currency",
                      value: currency.currencyCode,
                    );
                    if (context.mounted) {
                      GoRouter.of(context).pop(
                        true,
                      );
                    }
                  },
                  child: Card(
                    elevation: 1,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: ListTile(
                      title: Text(
                        currency.countryName,
                        style: AppStyle.styleRegular16(context).copyWith(
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF3F3D56),
                        ),
                      ),
                      subtitle: Text(
                        '${currency.currencyName} (${currency.currencyCode})',
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.grey[600]),
                      ),
                      leading: Icon(
                        Icons.monetization_on_outlined,
                        color: Theme.of(context).primaryColor,
                        size: 28.sp,
                      ),
                    ),
                  ),
                ),
              );
            }, childCount: arabCurrencies.length),
          ),
        ],
      ),
    );
  }
}
