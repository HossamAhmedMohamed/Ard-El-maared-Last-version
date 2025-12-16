// lib/features/products/presentation/widgets/product_variations_display_widget.dart

import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductVariationsDisplayWidget extends StatelessWidget {
  final List<ProductVariationModel> variations;
  final String? label;

  const ProductVariationsDisplayWidget({
    super.key,
    required this.variations,
    this.label,
  });

  // Group variations by type
  Map<String, List<ProductVariationModel>> _groupVariationsByType() {
    Map<String, List<ProductVariationModel>> grouped = {};
    for (var variation in variations) {
      if (!grouped.containsKey(variation.type)) {
        grouped[variation.type] = [];
      }
      grouped[variation.type]!.add(variation);
    }
    return grouped;
  }

  String _getTypeLabel(String type) {
    switch (type.toLowerCase()) {
      case 'color':
        return 'الألوان';
      case 'size':
        return 'المقاسات';
      default:
        return type;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'color':
        return Icons.palette_outlined;
      case 'size':
        return Icons.straighten_outlined;
      default:
        return Icons.category_outlined;
    }
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'color':
        return Colors.purple;
      case 'size':
        return AppColors.accentBlue;
      default:
        return Colors.grey;
    }
  }

  void _showVariationDetails(
    BuildContext context,
    ProductVariationModel variation,
  ) {
    final typeColor = _getTypeColor(variation.type);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
          ),
        ),
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 60.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    color:
                        variation.type.toLowerCase() == 'color' &&
                            variation.colorCode != null
                        ? _parseColor(variation.colorCode!)
                        : typeColor.withAlpha(50),
                    shape: variation.type.toLowerCase() == 'color'
                        ? BoxShape.circle
                        : BoxShape.rectangle,
                    borderRadius: variation.type.toLowerCase() != 'color'
                        ? BorderRadius.circular(12.r)
                        : null,
                    border: Border.all(
                      color: variation.type.toLowerCase() == 'color'
                          ? Colors.grey.shade300
                          : typeColor.withAlpha(50),
                      width: 3,
                    ),
                    boxShadow:
                        variation.type.toLowerCase() == 'color' &&
                            variation.colorCode != null
                        ? [
                            BoxShadow(
                              color: _parseColor(
                                variation.colorCode!,
                              ).withAlpha(100),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  child:
                      variation.type.toLowerCase() != 'color' ||
                          variation.colorCode == null
                      ? Center(
                          child: Text(
                            variation.value,
                            style: AppStyle.styleRegular14(context).copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 18.sp,
                              color: typeColor,
                            ),
                          ),
                        )
                      : null,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'تفاصيل ${_getTypeLabel(variation.type)}',
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        variation.value,
                        style: AppStyle.styleRegular14(context).copyWith(
                          color: Colors.grey.shade600,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, size: 24.sp),
                ),
              ],
            ),
            SizedBox(height: 24.h),

            // Details Grid
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    context,
                    icon: Icons.monetization_on_outlined,
                    label: 'السعر',
                    value: '${variation.price} ر.س',
                    color: Colors.green,
                  ),
                  SizedBox(height: 12.h),
                  _buildDetailRow(
                    context,
                    icon: Icons.inventory_2_outlined,
                    label: 'الكمية المتوفرة',
                    value: '${variation.quantity} قطعة',
                    color: Colors.blue,
                  ),
                  if (variation.type.toLowerCase() == 'color' &&
                      variation.colorCode != null) ...[
                    SizedBox(height: 12.h),
                    _buildDetailRow(
                      context,
                      icon: Icons.color_lens_outlined,
                      label: 'كود اللون',
                      value: variation.colorCode!,
                      color: Colors.purple,
                    ),
                  ],
                  // SizedBox(height: 12.h),
                  // _buildDetailRow(
                  //   context,
                  //   icon: variation.isActive
                  //       ? Icons.check_circle_outline
                  //       : Icons.cancel_outlined,
                  //   label: 'الحالة',
                  //   value: variation.isActive ? 'نشط' : 'غير نشط',
                  //   color: variation.isActive ? Colors.green : Colors.red,
                  // ),
                ],
              ),
            ),

            // Image if exists
            if (variation.image != null) ...[
              SizedBox(height: 16.h),
              Text(
                'صورة المنتج',
                style: AppStyle.styleRegular14(
                  context,
                ).copyWith(fontWeight: FontWeight.w600, color: Colors.black),
              ),
              SizedBox(height: 8.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.network(
                  variation.image!,
                  height: 200.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200.h,
                    color: Colors.grey.shade200,
                    child: Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        size: 50.sp,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
            ],

            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: color.withAlpha(30),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, size: 20.sp, color: color),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppStyle.styleRegular14(
                  context,
                ).copyWith(fontSize: 12.sp, color: Colors.grey.shade600),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: AppStyle.styleRegular14(
                  context,
                ).copyWith(fontWeight: FontWeight.w600, color: Colors.black),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _parseColor(String? colorCode) {
    if (colorCode == null || colorCode.isEmpty) {
      return Colors.grey;
    }
    final hexCode = colorCode.replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }

   

  @override
  Widget build(BuildContext context) {
    final groupedVariations = _groupVariationsByType();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Variations by type
          ...groupedVariations.entries.map((entry) {
            final type = entry.key;
            final typeVariations = entry.value;
            final typeColor = _getTypeColor(type);
            final typeIcon = _getTypeIcon(type);
            final isColorType = type.toLowerCase() == 'color';

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Type Header
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: typeColor.withAlpha(30),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(typeIcon, size: 18.sp, color: typeColor),
                      SizedBox(width: 8.w),
                      Text(
                        _getTypeLabel(type),
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w600,
                          color: typeColor,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: typeColor.withAlpha(50),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Text(
                          '${typeVariations.length}',
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                            color: typeColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.h),

                // Variations Grid - Different layout for colors
                isColorType
                    ? Wrap(
                        spacing: 10.w,
                        runSpacing: 12.h,
                        children: typeVariations.map((variation) {
                          return GestureDetector(
                            onTap: () =>
                                _showVariationDetails(context, variation),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 2.w,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: Colors.purple.withAlpha(50),
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Color Circle
                                  Container(
                                    width: 30.w,
                                    height: 30.h,
                                    decoration: BoxDecoration(
                                      color: variation.colorCode != null
                                          ? _parseColor(variation.colorCode!)
                                          : Colors.grey,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                        width: 3,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 6.w),

                                  // Color Name
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        variation.value,
                                        style: AppStyle.styleRegular14(context)
                                            .copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                        textAlign: TextAlign.center,
                                      ),
                                      SizedBox(height: 8.h),

                                      // Price & Quantity
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 6.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.green.withAlpha(30),
                                          borderRadius: BorderRadius.circular(
                                            8.r,
                                          ),
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              // mainAxisAlignment:
                                              //     MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons
                                                      .monetization_on_outlined,
                                                  size: 14.sp,
                                                  color: Colors.green,
                                                ),
                                                SizedBox(width: 4.w),
                                                Text(
                                                  '${variation.price} ر.س',
                                                  style:
                                                      AppStyle.styleRegular14(
                                                        context,
                                                      ).copyWith(
                                                        fontSize: 12.sp,
                                                        color: Colors.green,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 4.h),
                                            Row(
                                              // mainAxisAlignment:
                                              //     MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  Icons.inventory_2_outlined,
                                                  size: 14.sp,
                                                  color: Colors.blue,
                                                ),
                                                SizedBox(width: 4.w),
                                                Text(
                                                  '${variation.quantity} قطعة',
                                                  style:
                                                      AppStyle.styleRegular14(
                                                        context,
                                                      ).copyWith(
                                                        fontSize: 12.sp,
                                                        color: Colors.blue,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      )
                    : Wrap(
                        spacing: 8.w,
                        runSpacing: 8.h,
                        children: typeVariations.map((variation) {
                          return GestureDetector(
                            onTap: () =>
                                _showVariationDetails(context, variation),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 8.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(
                                  color: typeColor.withAlpha(50),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withAlpha(10),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 24.w,
                                    height: 24.h,
                                    decoration: BoxDecoration(
                                      color: typeColor.withAlpha(50),
                                      borderRadius: BorderRadius.circular(6.r),
                                    ),
                                    child: Center(
                                      child: Text(
                                        variation.value,
                                        style: AppStyle.styleRegular14(context)
                                            .copyWith(
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.bold,
                                              color: typeColor,
                                            ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        variation.value,
                                        style: AppStyle.styleRegular14(context)
                                            .copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13.sp,
                                              color: Colors.black,
                                            ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Row(
                                        children: [
                                          Text(
                                            '${variation.price} ر.س',
                                            style:
                                                AppStyle.styleRegular14(
                                                  context,
                                                ).copyWith(
                                                  fontSize: 11.sp,
                                                  color: Colors.green,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                          SizedBox(width: 8.w),
                                          Text(
                                            '•',
                                            style: TextStyle(
                                              color: Colors.grey.shade400,
                                            ),
                                          ),
                                          SizedBox(width: 8.w),
                                          Text(
                                            '${variation.quantity} قطعة',
                                            style:
                                                AppStyle.styleRegular14(
                                                  context,
                                                ).copyWith(
                                                  fontSize: 11.sp,
                                                  color: Colors.blue,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 8.w),
                                  Icon(
                                    Icons.info_outline,
                                    size: 16.sp,
                                    color: Colors.grey.shade400,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                SizedBox(height: 16.h),
              ],
            );
          }),
        ],
      ),
    );
  }
}
