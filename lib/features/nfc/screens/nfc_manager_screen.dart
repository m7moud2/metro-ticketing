import 'package:flutter/material.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:provider/provider.dart';

// 1. النماذج (Models)
class NfcCard {
  final String id;
  final String type;
  final double balance;

  NfcCard({required this.id, this.type = 'regular', this.balance = 0.0});

  factory NfcCard.fromJson(Map<String, dynamic> json) {
    return NfcCard(
      id: json['id'] as String,
      type: json['type'] as String? ?? 'regular',
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class NfcResult {
  final bool success;
  final String message;
  final dynamic data;

  NfcResult({required this.success, required this.message, this.data});

  factory NfcResult.failure(String message) =>
      NfcResult(success: false, message: message);
}

// 2. الخدمة والمزود (Provider)
enum NfcStatus { initializing, ready, scanning, error }

class NfcProvider with ChangeNotifier {
  NfcStatus _status = NfcStatus.initializing;
  String _message = 'Initializing NFC...';
  bool _isReading = false;
  NfcResult? _lastResult;

  NfcStatus get status => _status;
  String get message => _message;
  bool get isReading => _isReading;
  NfcResult? get lastResult => _lastResult;

  Future<void> initialize() async {
    try {
      bool isAvailable = await NfcManager.instance.isAvailable();
      if (!isAvailable) {
        _updateState(NfcStatus.error, 'NFC not available on this device');
        return;
      }
      _updateState(NfcStatus.ready, 'Ready to scan');
    } catch (e) {
      _updateState(NfcStatus.error, 'Error initializing NFC: ${e.toString()}');
    }
  }

  Future<void> startNfcSession(Function(NfcResult) onResult) async {
    debugPrint('Attempting to start NFC session...');
    if (_isReading || _status != NfcStatus.ready) {
      debugPrint('Cannot start session: isReading=$_isReading, status=$_status');
      return;
    }

    _isReading = true;
    _status = NfcStatus.scanning;
    notifyListeners();

    try {
      // Ensure any previous session is stopped
      await NfcManager.instance.stopSession().catchError((_) {});

      await NfcManager.instance.startSession(
        onDiscovered: (NfcTag tag) async {
          debugPrint('NFC Tag Discovered: ${tag.data}');
          final result = await _handleTag(tag);
          
          // Stop session immediately after discovery
          await NfcManager.instance.stopSession();
          
          _lastResult = result;
          _isReading = false;
          _status = NfcStatus.ready;
          notifyListeners();
          onResult(result);
        },
        onError: (error) async {
          debugPrint('NFC Session Error: $error');
          _isReading = false;
          _status = NfcStatus.error;
          notifyListeners();
          onResult(NfcResult.failure('Scan error: ${error.toString()}'));
        },
      );
    } catch (e) {
      debugPrint('Exception starting NFC session: $e');
      _isReading = false;
      _status = NfcStatus.error;
      notifyListeners();
      onResult(NfcResult.failure('Error: ${e.toString()}'));
    }
  }

  Future<NfcResult> _handleTag(NfcTag tag) async {
    try {
      // يمكنك هنا فحص أنواع الـ tag المختلفة واستخراج المعرفات أو البيانات
      String? cardId;
      if (tag.data.containsKey('nfca')) {
        final nfca = tag.data['nfca'];
        if (nfca != null && nfca['identifier'] != null) {
          final identifier = (nfca['identifier'] as List<int>)
              .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
              .join(':');
          cardId = identifier;
        }
      } else if (tag.data.containsKey('mifare')) {
         final mifare = tag.data['mifare'];
         if (mifare != null && mifare['identifier'] != null) {
           final identifier = (mifare['identifier'] as List<int>)
               .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
               .join(':');
           cardId = identifier;
         }
      } else if (tag.data.containsKey('isodep')) {
         final isodep = tag.data['isodep'];
         if (isodep != null && isodep['identifier'] != null) {
           final identifier = (isodep['identifier'] as List<int>)
               .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
               .join(':');
           cardId = identifier;
         }
      }
      
      // Fallback for demo purposes if no ID found
      cardId ??= 'DEMO:${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
      debugPrint('Discovered NFC tag with ID: $cardId, data: ${tag.data}');

      // Generate a deterministic balance based on the card ID
      // This ensures the same card always shows the same balance for the demo
      double balance = 0.0;
      // Simple hash: sum of byte values
      int sum = cardId.split(':').fold(0, (prev, curr) => prev + int.parse(curr, radix: 16));
      // Map to a realistic range (e.g., 10.00 to 200.00 EGP)
      balance = 10.0 + (sum % 190); 
    
      await Future.delayed(const Duration(seconds: 1));
      return NfcResult(
        success: true,
        message: 'تم قراءة الكارت بنجاح',
        data: {
          'cardId': cardId ?? 'unknown',
          'balance': balance.toStringAsFixed(2),
        },
      );
    } catch (e) {
      return NfcResult.failure('Error processing tag: ${e.toString()}');
    }
  }

  void _updateState(NfcStatus status, String message) {
    _status = status;
    _message = message;
    notifyListeners();
  }
}

// 3. الشاشة الرئيسية
class NfcManagerScreen extends StatefulWidget {
  const NfcManagerScreen({super.key});

  @override
  State<NfcManagerScreen> createState() => _NfcManagerScreenState();
}

class _NfcManagerScreenState extends State<NfcManagerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NfcProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NFC Manager'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<NfcProvider>().initialize(),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Consumer<NfcProvider>(
      builder: (context, provider, _) {
        if (provider.status == NfcStatus.initializing) {
          return _buildLoading();
        }

        if (provider.status == NfcStatus.error) {
          return _buildError(provider);
        }

        if (provider.status == NfcStatus.ready ||
            provider.status == NfcStatus.scanning) {
          return _buildMainContent(provider);
        }

        return const Center(
            child: Text('Unknown NFC Status')); // حالة غير متوقعة
      },
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 20),
          Text('Initializing NFC...'),
        ],
      ),
    );
  }

  Widget _buildError(NfcProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error, color: Colors.red, size: 50),
          const SizedBox(height: 20),
          Text(
            provider.message,
            style: const TextStyle(color: Colors.red, fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: provider.initialize,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(NfcProvider provider) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          _buildScanButton(provider),
          const SizedBox(height: 30),
          _buildLastResult(provider),
        ],
      ),
    );
  }

  Widget _buildScanButton(NfcProvider provider) {
    return ElevatedButton(
      onPressed: provider.isReading || provider.status != NfcStatus.ready
          ? null
          : () {
              debugPrint('Start NFC Scan button pressed');
              provider.startNfcSession(_handleScanResult);
            },
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        padding: const EdgeInsets.symmetric(vertical: 15),
      ),
      child: provider.isReading
          ? const CircularProgressIndicator(color: Colors.white)
          : const Text('Start NFC Scan', style: TextStyle(fontSize: 18)),
    );
  }

  Widget _buildLastResult(NfcProvider provider) {
    if (provider.lastResult == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text('No scan results yet'),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(
              provider.lastResult!.success ? 'SUCCESS' : 'ERROR',
              style: TextStyle(
                color: provider.lastResult!.success ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 10),
            Text(provider.lastResult!.message),
            if (provider.lastResult!.data != null) ...[
              const SizedBox(height: 15),
              const Divider(),
              const SizedBox(height: 10),
              const Text('رصيد الكارت الحالي',
                  style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 5),
              Text(
                '${provider.lastResult!.data['balance']} ج.م',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 10),
              Text('Card ID: ${provider.lastResult!.data['cardId']}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ],
        ),
      ),
    );
  }

  void _handleScanResult(NfcResult result) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(result.message),
        backgroundColor: result.success ? Colors.green : Colors.red,
      ),
    );
  }
}

// 4. كيفية الاستخدام في التطبيق الرئيسي
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => NfcProvider(),
      child: const MaterialApp(
        home: NfcManagerScreen(),
      ),
    ),
  );
}
