import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/profile/data/models/profile_selection_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SecondSelectionProfile extends StatefulWidget {
  const SecondSelectionProfile({super.key, required this.secondSelections});

  final List<ProfileSelectionModel> secondSelections;

  @override
  State<SecondSelectionProfile> createState() => _SecondSelectionProfileState();
}

class _SecondSelectionProfileState extends State<SecondSelectionProfile> {
  Future<void> getCurrency() async {
    currency = await sl<SecureCacheHelper>().getData(key: "currency");
    setState(() {});
  }

  String? currency;

  @override
  void initState() {
    getCurrency();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(15),
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(widget.secondSelections.length, (index) {
          return InkWell(
            onTap:
             () async {
                widget.secondSelections[index].onTap?.call();
              // if (index == 0) {
              //   final result = await GoRouter.of(
              //     context,
              //   ).push(AppRouter.currenciesScreen);

              //   if (result == true) {
              //     getCurrency();
              //   }
              // } else {
              //   widget.secondSelections[index].onTap?.call();
              // }
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 10.h,
                    horizontal: 15.w,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            widget.secondSelections[index].image,
                            width: widget.secondSelections[index].width,
                            height: widget.secondSelections[index].height,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            widget.secondSelections[index].title,
                            style: AppStyle.styleRegular14(context).copyWith(
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        index == 1
                            ? "تغيير العنوان"
                            : index == 0
                            ? currency ?? ""
                            : "مصر",
                        style: AppStyle.styleRegular13(context).copyWith(
                          fontWeight: FontWeight.w400,
                          color: index == 1 ? AppColors.accentBlue : const Color(0xFF6C6C6C),
                        ),
                      ),
                    ],
                  ),
                ),

                if (index != widget.secondSelections.length - 1) ...[
                  // SizedBox(height: 5.h),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: const Color(0xFFEBEBEB),
                          thickness: 1.w,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          );
        }),
      ),
    );
  }
}
