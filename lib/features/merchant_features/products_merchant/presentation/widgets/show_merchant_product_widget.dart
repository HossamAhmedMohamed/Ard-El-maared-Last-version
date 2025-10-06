import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';

class ShowMerchantProductWidget extends StatefulWidget {
  const ShowMerchantProductWidget({
    super.key,
  });

  @override
  State<ShowMerchantProductWidget> createState() => _ShowMerchantProductWidgetState();
}

class _ShowMerchantProductWidgetState extends State<ShowMerchantProductWidget> {

  bool enabled = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "عرض المنتج",
            style: AppStyle.styleRegular16(context).copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
    
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 10.h,
            ),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: const Color(0xFFD1D1DB),
                width: 1.w,
              ),
            ),
    
            child: Row(
              children: [
                FlutterSwitch(
                  width: 37.w,
                  height: 17.h,
                  toggleSize: 15.0,
                  value: enabled,
                  borderRadius: 30.r,
                  padding: 2.0,
                  activeColor: const Color(0xFF4CAF50),
                  onToggle: (value) {
                    setState(() {
                      enabled = value;
                    });
                  },
                ),
    
                SizedBox(width: 12.w),
    
                Text(
                  enabled ?  "مفعل" : "غير مفعل",
                  style: AppStyle.styleRegular15(context).copyWith(
                    color: enabled ?const Color(0xFF4CAF50) : Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
