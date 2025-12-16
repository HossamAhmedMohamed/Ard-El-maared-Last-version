import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const SizedBox(),
        actions: [ IconButton(
          icon: const Icon(Icons.arrow_forward, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        )],
        title:  Text(
          'المحفظة',
          style: AppStyle.styleRegular16(context).copyWith(
            color: Colors.black,
            fontFamily: "Almarai",
          )
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Card Section
              Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [Color(0xFF1E4D7B), Color(0xFF2E7BA6)],
                  ),
                ),
                child: Stack(
                  children: [
                    // Globe background image (optional)
                    const Positioned(
                      bottom: -20,
                      left: -20,
                      child: Opacity(
                        opacity: 0.2,
                        child: Icon(
                          Icons.public,
                          size: 150,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Chip icon
                          Container(
                            width: 45,
                            height: 35,
                            decoration: BoxDecoration(
                              color: Colors.amber[100],
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Icon(
                              Icons.credit_card,
                              color: Colors.grey[800],
                              size: 20,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'رصيدك الحالي',
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Almarai",
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 8.0),
                                child: Text(
                                  'KWD',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                '223,000',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Add Money Button
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E4D7B),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.add_circle_outline,
                      size: 20,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'إضافة المال',
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Almarai",
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Header Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'المعاملات',
                      style: AppStyle.styleBold16(context).copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontFamily: "Almarai",
                      ),
                    ),

                    Text(
                      'عرض الكل',
                      style: AppStyle.styleRegular14(
                        context,
                      ).copyWith(color: Colors.grey, fontFamily: "Almarai"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Transaction List
              const TransactionItem(
                amount: '30',
                title: 'عملية شراء',
                date: '23 ديسمبر 2025',
              ),
              const TransactionItem(
                amount: '30',
                title: 'عملية شراء',
                date: '23 ديسمبر 2025',
              ),
              const TransactionItem(
                amount: '30',
                title: 'عملية شراء',
                date: '23 ديسمبر 2025',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TransactionItem extends StatelessWidget {
  final String amount;
  final String title;
  final String date;

  const TransactionItem({
    super.key,
    required this.amount,
    required this.title,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(100),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Title and Date
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: AppStyle.styleRegular16(
                  context,
                ).copyWith(color: Colors.black, fontFamily: "Almarai"),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          // Amount
          Row(
            children: [
              const Text(
                'KWD',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),

              const SizedBox(width: 4),

              Text(
                amount,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
