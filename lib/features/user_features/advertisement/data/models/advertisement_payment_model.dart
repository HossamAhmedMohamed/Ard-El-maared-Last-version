// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class AdvertisementPaymentModel {
  final String title;
  final String description;
  final String price;
  final VoidCallback onTap;
  AdvertisementPaymentModel({
    required this.title,
    required this.description,
    required this.price,
    required this.onTap,
  });
}
