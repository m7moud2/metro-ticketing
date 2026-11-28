import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/core/widgets/transaction_item.dart';
import 'package:metro_ticketing/features/payment/payment_screen.dart';
import 'package:metro_ticketing/features/wallet/transaction_history_screen.dart';
import 'package:metro_ticketing/features/wallet/transfer_balance_dialog.dart';
import 'package:metro_ticketing/features/wallet/providers/wallet_provider.dart';
import 'package:metro_ticketing/features/wallet/metro_card_recharge_screen.dart';
import 'package:metro_ticketing/features/scan/presentation/pages/qr_scan_screen.dart';
import 'package:metro_ticketing/features/nfc/screens/nfc_manager_screen.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WalletProvider>(
      builder: (context, walletProvider, child) {
        if (walletProvider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text('المحفظة', style: TextStyle(fontWeight: FontWeight.bold)),
            centerTitle: true,
            elevation: 0,
            actions: [
              IconButton(
                icon: const Icon(Icons.history),
                onPressed: () => _showFullHistory(context, walletProvider),
                tooltip: 'سجل المعاملات',
              ),
            ],
          ),
          body: Column(
            children: [
              _buildBalanceCard(walletProvider.currentBalance),
              const SizedBox(height: 16),
              _buildQuickActions(context, walletProvider),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'آخر المعاملات',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _showFullHistory(context, walletProvider),
                      child: const Text(
                        'عرض الكل',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: walletProvider.transactions.isEmpty
                    ? _buildEmptyTransactions(context)
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: walletProvider.transactions.length > 5 
                            ? 5 
                            : walletProvider.transactions.length,
                        separatorBuilder: (context, index) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          return TransactionItem(
                            transaction: walletProvider.transactions[index],
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBalanceCard(double currentBalance) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'الرصيد الحالي',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.textWhite.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.verified_user, color: AppColors.textWhite, size: 16),
                    SizedBox(width: 4),
                    Text(
                      'موثق',
                      style: TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '${currentBalance.toStringAsFixed(2)} جنيه',
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: AppColors.textWhite,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildBalanceInfo(Icons.account_balance_wallet, 'رصيد متاح'),
              const SizedBox(width: 24),
              _buildBalanceInfo(Icons.trending_up, '+15% هذا الشهر'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textWhite.withOpacity(0.8), size: 16),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            color: AppColors.textWhite.withOpacity(0.9),
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context, WalletProvider walletProvider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.add_circle,
                  label: 'شحن',
                  color: AppColors.success,
                  onPressed: () => _navigateToPayment(context, walletProvider),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  icon: Icons.send,
                  label: 'تحويل',
                  color: AppColors.primary,
                  onPressed: () => _showTransferDialog(context, walletProvider),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.nfc,
                  label: 'شحن الكارت',
                  color: Colors.orange,
                  onPressed: () => _navigateToMetroCardRecharge(context),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  icon: Icons.qr_code_scanner,
                  label: 'مسح QR',
                  color: AppColors.secondary,
                  onPressed: () => _scanQrCode(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  icon: Icons.credit_card,
                  label: 'استعلام الرصيد',
                  color: Colors.purple,
                  onPressed: () => _navigateToCheckBalance(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyTransactions(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.receipt_long_outlined, size: 80, color: AppColors.textLight),
          const SizedBox(height: 16),
          const Text(
            'لا توجد معاملات حالياً',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'ابدأ بشحن رصيدك الآن',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textMedium,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              final walletProvider = context.read<WalletProvider>();
              _navigateToPayment(context, walletProvider);
            },
            icon: const Icon(Icons.add_circle_outline),
            label: const Text('شحن الرصيد'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.textWhite,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToPayment(BuildContext context, WalletProvider walletProvider) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PaymentScreen(),
      ),
    ).then((value) {
      if (value != null && value is double) {
        walletProvider.addBalance(value, 'شحن الرصيد');
        
        if (!context.mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم شحن ${value.toStringAsFixed(0)} جنيه بنجاح'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
  }

  void _scanQrCode(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const QrScanScreen(
          title: 'مسح رمز الدفع',
          description: 'قم بمسح رمز QR للدفع أو التحويل',
        ),
      ),
    );

    if (result != null && context.mounted) {
      _simulateQrScan(context, result);
    }
  }

  void _simulateQrScan(BuildContext context, String scanResult) {
    // هنا يمكن تحليل نتيجة المسح (scanResult)
    // مثال: payment:50:user_123
    
    // محاكاة نتيجة المسح
    const amount = 50.0;
    const recipient = 'أحمد محمد';
    
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: AppColors.success),
              SizedBox(width: 12),
              Text('تم المسح بنجاح!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPaymentDetailRow('المستلم:', recipient),
              const SizedBox(height: 12),
              _buildPaymentDetailRow('المبلغ:', '$amount ج.م'),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.warning.withOpacity(0.3)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: AppColors.warning, size: 20),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'تأكد من صحة البيانات قبل الدفع',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.warning,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تم تحويل $amount ج.م إلى $recipient بنجاح'),
                    backgroundColor: AppColors.success,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: Colors.white,
              ),
              child: const Text('تأكيد الدفع'),
            ),
          ],
        ),
      );

  }

  Widget _buildPaymentDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textMedium,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  void _showFullHistory(BuildContext context, WalletProvider walletProvider) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TransactionHistoryScreen(
          transactions: walletProvider.transactions,
        ),
      ),
    );
  }

  void _showTransferDialog(BuildContext context, WalletProvider walletProvider) {
    showDialog(
      context: context,
      builder: (context) => TransferBalanceDialog(
        currentBalance: walletProvider.currentBalance,
        onTransfer: (amount, recipient) async {
          try {
            await walletProvider.transferBalance(amount, recipient);
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('تم تحويل ${amount.toStringAsFixed(0)} جنيه إلى $recipient بنجاح'),
                  backgroundColor: AppColors.success,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          } catch (e) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(e.toString()),
                  backgroundColor: AppColors.error,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          }
        },
      ),
    );
  }

  void _navigateToMetroCardRecharge(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MetroCardRechargeScreen(),
      ),
    );
  }

  void _navigateToCheckBalance(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChangeNotifierProvider(
          create: (_) => NfcProvider(),
          child: const NfcManagerScreen(),
        ),
      ),
    );
  }
}
