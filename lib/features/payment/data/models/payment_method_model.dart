import 'package:flutter/material.dart';

enum PaymentMethodType {
  creditCard,
  debitCard,
  vodafoneCash,
  orangeCash,
  etisalatCash,
  fawry,
  instapay,
  bankTransfer,
}

class PaymentMethod {
  final String id;
  final String nameAr;
  final String nameEn;
  final PaymentMethodType type;
  final IconData icon;
  final Color color;
  final bool isActive;
  final String? description;

  const PaymentMethod({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.type,
    required this.icon,
    required this.color,
    this.isActive = true,
    this.description,
  });
}
