// widgets/custom_bar_chart.dart

import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/platform_merchant/data/models/charts_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CustomBarChart extends StatelessWidget {
  final List<ChartDataModel> chartData;
  final double screenWidth;
  final String? title;
  final Color? primaryColor;
  final Color? secondaryColor;
  final double? height;
  final Function(ChartDataModel)? onBarTap;

  const CustomBarChart({
    super.key,
    required this.chartData,
    required this.screenWidth,
    this.title,
    this.primaryColor,
    this.secondaryColor,
    this.height,
    this.onBarTap,
  });

  Color _getColorBasedOnValue(double value) {
    double threshold = 10000.0;

    if (value >= threshold) {
      return secondaryColor ?? const Color(0xFF3DD34C);
    } else {
      return primaryColor ?? const Color(0xFF6D62F7);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenWidth >= 800 ? 240.h : 180.h,
      padding: EdgeInsets.only(top: 20.h, bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: SfCartesianChart(
        plotAreaBorderWidth: 0,
        backgroundColor: Colors.transparent,

        // Tooltip Configuration
        // tooltipBehavior: TooltipBehavior(
        //   enable: true,
        //   animationDuration: 300,
        //   borderWidth: 0,
        //   textStyle: AppStyle.styleRegular12(
        //     context,
        //   ).copyWith(color: Colors.white, fontWeight: FontWeight.w600),
        //   elevation: 0,
        // ),

        // Primary X Axis
        primaryXAxis: CategoryAxis(
          majorGridLines: const MajorGridLines(width: 0),
          axisLine: const AxisLine(width: 0),
          labelStyle: AppStyle.styleRegular10(
            context,
          ).copyWith(color: Colors.black, fontWeight: FontWeight.w700),
          majorTickLines: const MajorTickLines(size: 0),
        ),

        // Primary Y Axis
        primaryYAxis: NumericAxis(
          majorGridLines: MajorGridLines(
            width: 1.w,
            color: const Color(0xFFE0E0E0),
          ),
          axisLine: const AxisLine(width: 0),
          labelsExtent: 0,
          labelPosition: ChartDataLabelPosition.inside,
          labelStyle: const TextStyle(color: Colors.transparent, fontSize: 0),
          majorTickLines: const MajorTickLines(size: 0),

          interval: null,
          desiredIntervals: 4,
        ),

        series: <CartesianSeries>[
          ColumnSeries<ChartDataModel, String>(
            dataSource: chartData,
            xValueMapper: (ChartDataModel data, _) => data.category,
            yValueMapper: (ChartDataModel data, _) => data.value1,

            pointColorMapper: (ChartDataModel data, _) =>
                _getColorBasedOnValue(data.value1),

            width: 0.35,
            // spacing: 0.6,
            // borderRadius: BorderRadius.only(
            //   topLeft: Radius.circular(4.r),
            //   topRight: Radius.circular(4.r),
            // ),
            onPointTap: (ChartPointDetails details) {
              if (onBarTap != null && details.pointIndex != null) {
                onBarTap!(chartData[details.pointIndex!]);
              }
            },
          ),
        ],
      ),
    );
  }
}
