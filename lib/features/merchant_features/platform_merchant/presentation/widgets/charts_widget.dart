// screens/chart_screen.dart

import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/platform_merchant/data/models/charts_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_bar_chart.dart';

class ChartWidget extends StatelessWidget {
  const ChartWidget({super.key, required this.screenWidth});
  final double screenWidth;
  // Sample Data
  List<ChartDataModel> _getChartData() {
    return [
      ChartDataModel(category: '10k', value1: 3000,  ),
      ChartDataModel(category: '20k', value1: 5000,),
      ChartDataModel(category: '30k', value1: 10000,),
      ChartDataModel(category: '40k', value1: 7000, ),
      ChartDataModel(category: '50k', value1: 14000, ),
      ChartDataModel(category: '60k', value1: 9000, ),
      ChartDataModel(category: '70k', value1: 16000, ),
      ChartDataModel(category: '80k', value1: 22000,),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("احصائيات", style: AppStyle.styleSemiBold20(context).copyWith(
          fontWeight: FontWeight.w500,
          color: const Color(0xFF121217),
        ),),
        SizedBox(height: 25.h),
        // Basic Chart
        CustomBarChart(
          chartData: _getChartData(),
          screenWidth: screenWidth,
          onBarTap: (data) {},
        ),
      ],
    );
  }
}
