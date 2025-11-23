import 'package:flutter/material.dart';
import 'models/nfc_result.dart';
import 'nfc_service.dart';

class NfcProvider with ChangeNotifier {
  final NfcService _service = NfcService();
  NfcResult? _lastResult;
  bool _isLoading = false;

  NfcResult? get lastResult => _lastResult;
  bool get isLoading => _isLoading;

  Future<void> readTag() async {
    _isLoading = true;
    notifyListeners();

    try {
      _lastResult = await _service.readTag();
    } catch (e) {
      _lastResult = NfcResult.failure(e.toString());
    }

    _isLoading = false;
    notifyListeners();
  }

  void reset() {
    _lastResult = null;
    notifyListeners();
  }
}
