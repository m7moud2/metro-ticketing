class NfcResult {
  final bool success;
  final String message;
  final Map<String, dynamic>? data;

  const NfcResult({
    required this.success,
    required this.message,
    this.data,
  });

  factory NfcResult.success(String message, [Map<String, dynamic>? data]) {
    return NfcResult(
      success: true,
      message: message,
      data: data,
    );
  }

  factory NfcResult.failure(String message, [Map<String, dynamic>? data]) {
    return NfcResult(
      success: false,
      message: message,
      data: data,
    );
  }

  @override
  String toString() {
    return 'NfcResult(success: \$success, message: \$message, data: \$data)';
  }
}
