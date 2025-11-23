import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:metro_ticketing/core/models/transaction.dart';
import 'dart:convert';

class WalletProvider with ChangeNotifier {
  double _currentBalance = 0.0;
  List<Transaction> _transactions = [];
  bool _isLoading = true;

  double get currentBalance => _currentBalance;
  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading;

  WalletProvider() {
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _currentBalance = prefs.getDouble('wallet_balance') ?? 275.50;
      
      final transactionsJson = prefs.getString('wallet_transactions');
      if (transactionsJson != null) {
        final List<dynamic> decoded = json.decode(transactionsJson);
        _transactions = decoded.map((e) => Transaction.fromJson(e)).toList();
      } else {
        // Initialize with default transactions
        _transactions = [
          Transaction(
            id: '1',
            date: DateTime.now().subtract(const Duration(hours: 1)),
            description: 'شراء تذكرة - محطة الأوبرا',
            amount: -5.00,
            type: TransactionType.ticketPurchase,
          ),
          Transaction(
            id: '2',
            date: DateTime.now().subtract(const Duration(days: 1)),
            description: 'شحن الرصيد عبر فيزا',
            amount: 200.00,
            type: TransactionType.recharge,
          ),
        ];
        await _saveData();
      }
    } catch (e) {
      debugPrint('Error loading wallet data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('wallet_balance', _currentBalance);
      
      final transactionsJson = json.encode(
        _transactions.map((e) => e.toJson()).toList(),
      );
      await prefs.setString('wallet_transactions', transactionsJson);
    } catch (e) {
      debugPrint('Error saving wallet data: $e');
    }
  }

  Future<void> addBalance(double amount, String description) async {
    _currentBalance += amount;
    _transactions.insert(
      0,
      Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        date: DateTime.now(),
        description: description,
        amount: amount,
        type: TransactionType.recharge,
      ),
    );
    await _saveData();
    notifyListeners();
  }

  Future<void> deductBalance(double amount, String description) async {
    if (_currentBalance >= amount) {
      _currentBalance -= amount;
      _transactions.insert(
        0,
        Transaction(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          date: DateTime.now(),
          description: description,
          amount: -amount,
          type: TransactionType.ticketPurchase,
        ),
      );
      await _saveData();
      notifyListeners();
      return;
    }
    throw Exception('رصيد غير كافٍ');
  }

  Future<void> transferBalance(double amount, String recipient) async {
    if (_currentBalance >= amount) {
      _currentBalance -= amount;
      _transactions.insert(
        0,
        Transaction(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          date: DateTime.now(),
          description: 'تحويل إلى $recipient',
          amount: -amount,
          type: TransactionType.ticketPurchase,
        ),
      );
      await _saveData();
      notifyListeners();
      return;
    }
    throw Exception('رصيد غير كافٍ');
  }
}
