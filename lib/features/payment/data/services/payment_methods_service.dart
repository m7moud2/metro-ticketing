import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/features/payment/data/models/payment_method_model.dart';

class PaymentMethodsService {
  static List<PaymentMethod> getAllPaymentMethods() {
    return [
      const PaymentMethod(
        id: 'visa',
        nameAr: 'فيزا',
        nameEn: 'Visa',
        type: PaymentMethodType.creditCard,
        icon: Icons.credit_card,
        color: AppColors.visa,
        description: 'بطاقة فيزا الائتمانية',
      ),
      const PaymentMethod(
        id: 'mastercard',
        nameAr: 'ماستركارد',
        nameEn: 'Mastercard',
        type: PaymentMethodType.creditCard,
        icon: Icons.credit_card,
        color: AppColors.mastercard,
        description: 'بطاقة ماستركارد الائتمانية',
      ),
      const PaymentMethod(
        id: 'debit',
        nameAr: 'بطاقة مدى',
        nameEn: 'Debit Card',
        type: PaymentMethodType.debitCard,
        icon: Icons.payment,
        color: AppColors.primaryDark,
        description: 'بطاقة الخصم المباشر',
      ),
      const PaymentMethod(
        id: 'vodafone_cash',
        nameAr: 'فودافون كاش',
        nameEn: 'Vodafone Cash',
        type: PaymentMethodType.vodafoneCash,
        icon: Icons.phone_android,
        color: AppColors.vodafoneCash,
        description: 'محفظة فودافون الإلكترونية',
      ),
      const PaymentMethod(
        id: 'orange_cash',
        nameAr: 'أورانج كاش',
        nameEn: 'Orange Cash',
        type: PaymentMethodType.orangeCash,
        icon: Icons.phone_android,
        color: Color(0xFFFF6600),
        description: 'محفظة أورانج الإلكترونية',
      ),
      const PaymentMethod(
        id: 'etisalat_cash',
        nameAr: 'اتصالات كاش',
        nameEn: 'Etisalat Cash',
        type: PaymentMethodType.etisalatCash,
        icon: Icons.phone_android,
        color: Color(0xFF00A651),
        description: 'محفظة اتصالات الإلكترونية',
      ),
      const PaymentMethod(
        id: 'fawry',
        nameAr: 'فوري',
        nameEn: 'Fawry',
        type: PaymentMethodType.fawry,
        icon: Icons.store,
        color: AppColors.fawry,
        description: 'الدفع عبر فوري',
      ),
      const PaymentMethod(
        id: 'instapay',
        nameAr: 'انستاباي',
        nameEn: 'InstaPay',
        type: PaymentMethodType.instapay,
        icon: Icons.qr_code_scanner,
        color: AppColors.instapay,
        description: 'التحويل الفوري بين البنوك',
      ),
      const PaymentMethod(
        id: 'bank_transfer',
        nameAr: 'تحويل بنكي',
        nameEn: 'Bank Transfer',
        type: PaymentMethodType.bankTransfer,
        icon: Icons.account_balance,
        color: AppColors.primaryDark,
        description: 'التحويل البنكي المباشر',
      ),
    ];
  }

  static PaymentMethod? getPaymentMethodById(String id) {
    try {
      return getAllPaymentMethods().firstWhere((method) => method.id == id);
    } catch (e) {
      return null;
    }
  }
}
