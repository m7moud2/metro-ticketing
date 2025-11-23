# 📱 Connect Flutter to Backend API

## Overview

This guide will help you connect your Flutter app to the deployed backend API.

---

## Step 1: Create API Service

Create a new file: `lib/core/services/api_service.dart`

```dart
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'YOUR_RAILWAY_URL_HERE'; // e.g., https://metro-backend.railway.app
  static const String apiPrefix = '/api/v1';
  
  late Dio _dio;
  String? _token;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: '$baseUrl$apiPrefix',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
      },
    ));

    // Add interceptor for auth token
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        if (_token != null) {
          options.headers['Authorization'] = 'Bearer $_token';
        }
        return handler.next(options);
      },
      onError: (error, handler) {
        debugPrint('API Error: ${error.message}');
        return handler.next(error);
      },
    ));

    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');
  }

  Future<void> setToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  Future<void> clearToken() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  // Auth APIs
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    final response = await _dio.post('/auth/register', data: {
      'email': email,
      'password': password,
      'fullName': fullName,
      if (phone != null) 'phone': phone,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> getProfile() async {
    final response = await _dio.get('/auth/profile');
    return response.data;
  }

  // Wallet APIs
  Future<Map<String, dynamic>> getBalance() async {
    final response = await _dio.get('/wallet/balance');
    return response.data;
  }

  Future<Map<String, dynamic>> rechargeWallet({
    required double amount,
    String? paymentMethod,
    String? paymentRef,
  }) async {
    final response = await _dio.post('/wallet/recharge', data: {
      'amount': amount,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      if (paymentRef != null) 'paymentRef': paymentRef,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> transferMoney({
    required String recipientEmail,
    required double amount,
  }) async {
    final response = await _dio.post('/wallet/transfer', data: {
      'recipientEmail': recipientEmail,
      'amount': amount,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> getTransactions({
    int page = 1,
    int limit = 20,
    String? type,
  }) async {
    final response = await _dio.get('/wallet/transactions', queryParameters: {
      'page': page,
      'limit': limit,
      if (type != null) 'type': type,
    });
    return response.data;
  }

  // Ticket APIs
  Future<Map<String, dynamic>> purchaseTicket({
    required String fromStation,
    required String toStation,
    String type = 'SINGLE',
  }) async {
    final response = await _dio.post('/tickets/purchase', data: {
      'fromStation': fromStation,
      'toStation': toStation,
      'type': type,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> getTickets({
    int page = 1,
    int limit = 20,
    String? status,
  }) async {
    final response = await _dio.get('/tickets', queryParameters: {
      'page': page,
      'limit': limit,
      if (status != null) 'status': status,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> validateTicket(String qrCode) async {
    final response = await _dio.post('/tickets/validate', data: {
      'qrCode': qrCode,
    });
    return response.data;
  }

  // Admin APIs
  Future<Map<String, dynamic>> getAdminStats() async {
    final response = await _dio.get('/admin/stats');
    return response.data;
  }

  Future<Map<String, dynamic>> getWeeklyRevenue() async {
    final response = await _dio.get('/admin/revenue/weekly');
    return response.data;
  }
}
```

---

## Step 2: Update AuthProvider

Update `lib/features/auth/providers/auth_provider.dart`:

```dart
import 'package:metro_ticketing/core/services/api_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  // ... existing code ...

  Future<bool> loginAsUser(String email, String password) async {
    try {
      final response = await _apiService.login(
        email: email,
        password: password,
      );

      if (response['success']) {
        final userData = response['data']['user'];
        final token = response['data']['token'];

        _isLoggedIn = true;
        _userId = userData['id'];
        _userName = userData['fullName'];
        _userEmail = userData['email'];
        _userRole = userData['role'] == 'ADMIN' ? UserRole.admin : UserRole.user;

        await _apiService.setToken(token);
        await _saveAuthData();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Login error: $e');
      return false;
    }
  }

  Future<bool> loginAsAdmin(String email, String password) async {
    // Same as loginAsUser, but check if role is ADMIN
    return loginAsUser(email, password);
  }

  Future<void> logout() async {
    await _apiService.clearToken();
    _isLoggedIn = false;
    _userId = '';
    _userName = '';
    _userEmail = '';
    _userRole = UserRole.user;
    
    await _saveAuthData();
    notifyListeners();
  }
}
```

---

## Step 3: Update WalletProvider

Update `lib/features/wallet/providers/wallet_provider.dart`:

```dart
import 'package:metro_ticketing/core/services/api_service.dart';

class WalletProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  double _currentBalance = 0.0;
  List<Transaction> _transactions = [];
  bool _isLoading = false;

  // ... getters ...

  Future<void> loadBalance() async {
    try {
      _isLoading = true;
      notifyListeners();

      final response = await _apiService.getBalance();
      if (response['success']) {
        _currentBalance = response['data']['balance'].toDouble();
      }
    } catch (e) {
      debugPrint('Error loading balance: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> rechargeWallet(double amount) async {
    try {
      final response = await _apiService.rechargeWallet(amount: amount);
      if (response['success']) {
        _currentBalance = response['data']['newBalance'].toDouble();
        await loadTransactions(); // Reload transactions
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error recharging wallet: $e');
      rethrow;
    }
  }

  Future<void> transferBalance(double amount, String recipient) async {
    try {
      final response = await _apiService.transferMoney(
        recipientEmail: recipient,
        amount: amount,
      );
      if (response['success']) {
        await loadBalance(); // Reload balance
        await loadTransactions(); // Reload transactions
      }
    } catch (e) {
      debugPrint('Error transferring: $e');
      rethrow;
    }
  }

  Future<void> loadTransactions() async {
    try {
      final response = await _apiService.getTransactions();
      if (response['success']) {
        _transactions = (response['data']['transactions'] as List)
            .map((t) => Transaction.fromJson(t))
            .toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading transactions: $e');
    }
  }
}
```

---

## Step 4: Update Config

Create `lib/core/config/api_config.dart`:

```dart
class ApiConfig {
  // Change this to your Railway URL
  static const String baseUrl = 'https://your-app.railway.app';
  
  // For local testing, use:
  // static const String baseUrl = 'http://10.0.2.2:3000'; // Android Emulator
  // static const String baseUrl = 'http://localhost:3000'; // iOS Simulator
}
```

---

## Step 5: Initialize on App Start

Update `lib/main.dart`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize API Service
  final apiService = ApiService();
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => WalletProvider()..loadBalance()),
        // ... other providers
      ],
      child: const MyApp(),
    ),
  );
}
```

---

## Step 6: Handle Errors

Create `lib/core/utils/error_handler.dart`:

```dart
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

void handleApiError(dynamic error, BuildContext context) {
  String message = 'حدث خطأ ما';
  
  if (error is DioException) {
    if (error.response?.data != null) {
      message = error.response!.data['message'] ?? message;
    } else {
      message = 'تحقق من اتصال الإنترنت';
    }
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
```

---

## Step 7: Test Connection

1. Deploy backend to Railway
2. Update `ApiConfig.baseUrl` with your Railway URL
3. Run Flutter app
4. Try to register/login

---

## Troubleshooting

### Connection Refused
- Make sure backend is deployed and running
- Check Railway URL is correct
- For Android emulator, use `10.0.2.2` instead of `localhost`

### CORS Errors
Backend already has CORS enabled! ✅

### 401 Unauthorized
- Token might be expired
- Try logging in again

---

## Testing Checklist

- [ ] Register new user
- [ ] Login
- [ ] View balance
- [ ] Recharge wallet
- [ ] Purchase ticket
- [ ] View transactions
- [ ] Admin login
- [ ] Admin dashboard

---

## Next Steps

Once connected:
1. Test all features
2. Handle loading states
3. Add offline support
4. Implement caching
5. Add error recovery

**Happy Coding! 🚀**
