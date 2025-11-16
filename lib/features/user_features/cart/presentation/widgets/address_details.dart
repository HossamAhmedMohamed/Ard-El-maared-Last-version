import 'dart:convert';

import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/shipping_address_model/shipping_address_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AddressDetails extends StatefulWidget {
  const AddressDetails({super.key, required this.screenWidth});
  final double screenWidth;

  @override
  State<AddressDetails> createState() => _AddressDetailsState();
}

class _AddressDetailsState extends State<AddressDetails> {
  String address = '';
  Future<void> getAddress() async {
    final updateAddress = await sl<SecureCacheHelper>().getData(
      key: 'shipping_address_data',
    );

    if (updateAddress != null && updateAddress.isNotEmpty) {
      final savedAddress = ShippingAddress.fromJson(jsonDecode(updateAddress));
      setState(() {
        address = savedAddress.address1;
      });
    }
  }

  @override
  void initState() {
    getAddress();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "تفاصيل العنوان",
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(color: Colors.black),
                ),

                GestureDetector(
                  onTap: () async {
                    final result = await GoRouter.of(
                      context,
                    ).push(AppRouter.shippingAddressScreen);

                    if (result == true) {
                      await getAddress();
                    }
                  },
                  child: Text(
                    "تعديل العنوان",
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: AppColors.accentBlue),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            SizedBox(
              width: widget.screenWidth * 0.8,
              child: Text(
                address,
                style: AppStyle.styleRegular15(
                  context,
                ).copyWith(
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6C6C6C)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
