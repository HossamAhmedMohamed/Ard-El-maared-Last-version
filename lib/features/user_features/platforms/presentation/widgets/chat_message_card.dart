import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatMessageCard extends StatelessWidget {
  final int index;
  const ChatMessageCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        mainAxisAlignment: index % 2 == 0
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(index % 2 == 0 ? 16 : 0),
                bottomRight: Radius.circular(index % 2 == 0 ? 0 : 16),
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
              ),
            ),
            color: index % 2 == 0 ? AppColors.accentBlue : Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width *0.7,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: index % 2 == 0 ? Colors.white : Colors.black,
                      ),
                    ),

                    const SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        index % 2 == 0
                            ?  Padding(
                              padding: EdgeInsets.only(left: 3.w),
                              child: Icon(Icons.check, color: Colors.white , size: 12.sp,),
                            )
                            : const SizedBox(),
                        Text(
                          "06:16",
                          style: AppStyle.styleRegular12(context).copyWith(
                            color: index % 2 == 0 ? Colors.white : Colors.black,
                          ),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
