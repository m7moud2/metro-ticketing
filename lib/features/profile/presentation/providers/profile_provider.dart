import 'package:flutter/foundation.dart';
import 'package:metro_ticketing/features/profile/data/models/user_profile.dart';

class ProfileProvider extends ChangeNotifier {
  UserProfile? _userProfile;
  bool _isLoading = false;
  String? _error;
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  String _selectedLanguage = 'ar';
  bool _isStudent = false;

  UserProfile? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get darkModeEnabled => _darkModeEnabled;
  String get selectedLanguage => _selectedLanguage;
  bool get isStudent => _isStudent;

  ProfileProvider() {
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Load mock user data
      _userProfile = UserProfile(
        id: '1',
        name: 'محمود عبدالكاوي',
        email: 'mahmoud@example.com',
        phone: '01012345678',
        isVerified: true,
        totalTickets: 24,
        totalTrips: 156,
        totalSavings: 450.0,
        createdAt: DateTime.now().subtract(const Duration(days: 180)),
      );
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'فشل تحميل بيانات المستخدم';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile({
    String? name,
    String? email,
    String? phone,
    String? imageUrl,
  }) async {
    if (_userProfile == null) return false;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      _userProfile = _userProfile!.copyWith(
        name: name,
        email: email,
        phone: phone,
        imageUrl: imageUrl,
      );
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'فشل تحديث البيانات';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> changePassword(String currentPassword, String newPassword) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Validate passwords
      if (currentPassword.isEmpty || newPassword.isEmpty) {
        _error = 'يرجى إدخال كلمات المرور';
        _isLoading = false;
        notifyListeners();
        return false;
      }
      
      if (newPassword.length < 6) {
        _error = 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
        _isLoading = false;
        notifyListeners();
        return false;
      }
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'فشل تغيير كلمة المرور';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void toggleNotifications(bool value) {
    _notificationsEnabled = value;
    notifyListeners();
    // Save to local storage
  }

  void toggleDarkMode(bool value) {
    _darkModeEnabled = value;
    notifyListeners();
    // Save to local storage and apply theme
  }

  void changeLanguage(String languageCode) {
    _selectedLanguage = languageCode;
    notifyListeners();
    // Save to local storage and apply language
  }

  Future<void> refreshProfile() async {
    await _loadUserProfile();
  }

  Future<bool> verifyStudent(String studentId, String universityName) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call for student verification
      await Future.delayed(const Duration(seconds: 2));
      
      // In real app, verify with university database
      if (studentId.isNotEmpty && universityName.isNotEmpty) {
        _isStudent = true;
        _isLoading = false;
        notifyListeners();
        return true;
      }
      
      _error = 'فشل التحقق من البيانات';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'فشل التحقق من حالة الطالب';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _userProfile = null;
    _notificationsEnabled = true;
    _darkModeEnabled = false;
    _selectedLanguage = 'ar';
    _isStudent = false;
    notifyListeners();
  }
}
