import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/nfc_result.dart';
import 'nfc_provider.dart';

class NfcUtils {
  static Future<NfcResult?> scan(BuildContext context) async {
    final provider = Provider.of<NfcProvider>(context, listen: false);
    await provider.readTag();
    return provider.lastResult;
  }

  static Widget scanButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () => scan(context),
      child: const Text('Scan NFC'),
    );
  }
}
