class TarweejPromoterEarningModel {
  final Period period;
  final num couponEarnings;
  final num affiliateEarnings;
  final num totalEarnings;
  final String currentBalance;

  TarweejPromoterEarningModel({
    required this.period,
    required this.couponEarnings,
    required this.affiliateEarnings,
    required this.totalEarnings,
    required this.currentBalance,
  });

  factory TarweejPromoterEarningModel.fromJson(Map<String, dynamic> json) {
    return TarweejPromoterEarningModel(
      period: Period.fromMap(json['period'] ?? {}),
      couponEarnings: (json['couponEarnings']) ?? 0,
      affiliateEarnings: (json['affiliateEarnings']) ?? 0,
      totalEarnings: (json['totalEarnings']) ?? 0,
      currentBalance: json['currentBalance'] ?? "0",
    );
  }
}

class Period {
  final DateTime start;
  final DateTime end;

  Period({required this.start, required this.end});

  factory Period.fromMap(Map<String, dynamic> map) {
    return Period(
      start: DateTime.parse(map['start'] as String),
      end: DateTime.parse(map['end'] as String),
    );
  }
}
