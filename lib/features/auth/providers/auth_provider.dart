import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum UserRole {
  user,
  admin,
}

class AuthProvider with ChangeNotifier {
  UserRole _userRole = UserRole.user;
  bool _isLoggedIn = false;
  String _userId = '';
  String _userName = '';
  String _userEmail = '';

  UserRole get userRole => _userRole;
  bool get isLoggedIn => _isLoggedIn;
  bool get isAdmin => _userRole == UserRole.admin;
  String get userId => _userId;
  String get userName => _userName;
  String get userEmail => _userEmail;

  AuthProvider() {
    _loadAuthData();
  }

  Future<void> _loadAuthData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isLoggedIn = prefs.getBool('is_logged_in') ?? false;
      _userId = prefs.getString('user_id') ?? '';
      _userName = prefs.getString('user_name') ?? '';
      _userEmail = prefs.getString('user_email') ?? '';
      final roleIndex = prefs.getInt('user_role') ?? 0;
      _userRole = UserRole.values[roleIndex];
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading auth data: $e');
    }
  }

  Future<void> _saveAuthData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_logged_in', _isLoggedIn);
      await prefs.setString('user_id', _userId);
      await prefs.setString('user_name', _userName);
      await prefs.setString('user_email', _userEmail);
      await prefs.setInt('user_role', _userRole.index);
    } catch (e) {
      debugPrint('Error saving auth data: $e');
    }
  }

  /// تسجيل دخول كمستخدم عادي
  Future<bool> loginAsUser(String email, String password) async {
    // محاكاة API call
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoggedIn = true;
    _userId = DateTime.now().millisecondsSinceEpoch.toString();
    _userName = 'مستخدم';
    _userEmail = email;
    _userRole = UserRole.user;
    
    await _saveAuthData();
    notifyListeners();
    return true;
  }

  /// تسجيل دخول كأدمن
  Future<bool> loginAsAdmin(String email, String password) async {
    // التحقق من بيانات الأدمن
    // في التطبيق الحقيقي، يتم التحقق من قاعدة البيانات
    const adminEmail = 'admin@metro.com';
    const adminPassword = 'admin123';
    
    if (email == adminEmail && password == adminPassword) {
      await Future.delayed(const Duration(seconds: 1));
      
      _isLoggedIn = true;
      _userId = 'admin_001';
      _userName = 'المدير';
      _userEmail = email;
      _userRole = UserRole.admin;
      
      await _saveAuthData();
      notifyListeners();
      return true;
    }
    
    return false;
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    _isLoggedIn = false;
    _userId = '';
    _userName = '';
    _userEmail = '';
    _userRole = UserRole.user;
    
    await _saveAuthData();
    notifyListeners();
  }

  /// ترقية مستخدم إلى أدمن (للاختبار فقط)
  Future<void> promoteToAdmin() async {
    _userRole = UserRole.admin;
    await _saveAuthData();
    notifyListeners();
  }

  /// تخفيض أدمن إلى مستخدم عادي
  Future<void> demoteToUser() async {
    _userRole = UserRole.user;
    await _saveAuthData();
    notifyListeners();
  }
}
