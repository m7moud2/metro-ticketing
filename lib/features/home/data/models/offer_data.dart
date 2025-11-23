import 'package:flutter/material.dart';

class OfferData {
  final String id;
  final String title;
  final String description;
  final String fullDescription;
  final String discount;
  final Color color;
  final IconData icon;
  final DateTime expiryDate;
  final String termsAndConditions;
  final String code;

  const OfferData({
    required this.id,
    required this.title,
    required this.description,
    required this.fullDescription,
    required this.discount,
    required this.color,
    required this.icon,
    required this.expiryDate,
    required this.termsAndConditions,
    required this.code,
  });
}
