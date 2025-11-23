import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/models/transaction.dart';
import 'package:metro_ticketing/core/widgets/transaction_item.dart';

class TransactionHistoryScreen extends StatelessWidget {
  final List<Transaction> transactions;

  const TransactionHistoryScreen({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('سجل المعاملات'),
        centerTitle: true,
      ),
      body: transactions.isEmpty
          ? const Center(child: Text('لا توجد معاملات سابقة'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: transactions.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                return TransactionItem(transaction: transactions[index]);
              },
            ),
    );
  }
}
