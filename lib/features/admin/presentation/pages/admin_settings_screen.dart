import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  bool _maintenanceMode = false;
  bool _allowNewRegistrations = true;
  bool _emailNotifications = true;
  bool _pushNotifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSystemSettings(),
                  const SizedBox(height: 16),
                  _buildNotificationSettings(),
                  const SizedBox(height: 16),
                  _buildDataManagement(),
                  const SizedBox(height: 16),
                  _buildSecuritySettings(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.settings, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'إعدادات النظام',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'تكوين وإدارة إعدادات التطبيق',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSystemSettings() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.tune, color: AppColors.primary, size: 24),
                SizedBox(width: 12),
                Text(
                  'إعدادات النظام',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          SwitchListTile(
            title: const Text('وضع الصيانة'),
            subtitle: const Text('تعطيل التطبيق مؤقتاً للصيانة'),
            value: _maintenanceMode,
            onChanged: (value) {
              setState(() => _maintenanceMode = value);
              _showConfirmDialog(
                'وضع الصيانة',
                'هل أنت متأكد من ${value ? 'تفعيل' : 'إلغاء'} وضع الصيانة؟',
                () {},
              );
            },
            activeColor: AppColors.warning,
          ),
          const Divider(height: 1),
          SwitchListTile(
            title: const Text('السماح بالتسجيل'),
            subtitle: const Text('السماح للمستخدمين الجدد بالتسجيل'),
            value: _allowNewRegistrations,
            onChanged: (value) => setState(() => _allowNewRegistrations = value),
            activeColor: AppColors.primary,
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.upgrade, color: AppColors.primary),
            title: const Text('إصدار التطبيق'),
            subtitle: const Text('v1.0.0'),
            trailing: ElevatedButton(
              onPressed: () {},
              child: const Text('التحقق من التحديثات'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationSettings() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.notifications, color: AppColors.primary, size: 24),
                SizedBox(width: 12),
                Text(
                  'إعدادات الإشعارات',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          SwitchListTile(
            title: const Text('إشعارات البريد الإلكتروني'),
            subtitle: const Text('إرسال إشعارات عبر البريد'),
            value: _emailNotifications,
            onChanged: (value) => setState(() => _emailNotifications = value),
            activeColor: AppColors.primary,
          ),
          const Divider(height: 1),
          SwitchListTile(
            title: const Text('الإشعارات الفورية'),
            subtitle: const Text('إرسال إشعارات فورية للمستخدمين'),
            value: _pushNotifications,
            onChanged: (value) => setState(() => _pushNotifications = value),
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildDataManagement() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.storage, color: AppColors.primary, size: 24),
                SizedBox(width: 12),
                Text(
                  'إدارة البيانات',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.backup, color: AppColors.primary),
            title: const Text('نسخ احتياطي للبيانات'),
            subtitle: const Text('آخر نسخ احتياطي: 2024-01-20'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: _createBackup,
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.restore, color: AppColors.warning),
            title: const Text('استعادة البيانات'),
            subtitle: const Text('استعادة من نسخة احتياطية'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: _restoreBackup,
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: AppColors.error),
            title: const Text('حذف البيانات القديمة'),
            subtitle: const Text('حذف البيانات الأقدم من 6 أشهر'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: _deleteOldData,
          ),
        ],
      ),
    );
  }

  Widget _buildSecuritySettings() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.security, color: AppColors.primary, size: 24),
                SizedBox(width: 12),
                Text(
                  'الأمان',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.password, color: AppColors.primary),
            title: const Text('تغيير كلمة مرور الأدمن'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: _changeAdminPassword,
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.shield, color: AppColors.primary),
            title: const Text('المصادقة الثنائية'),
            subtitle: const Text('تفعيل المصادقة الثنائية للأدمن'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.history, color: AppColors.primary),
            title: const Text('سجل تسجيلات الدخول'),
            subtitle: const Text('عرض سجل دخول الأدمن'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  void _showConfirmDialog(String title, String message, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              onConfirm();
              Navigator.pop(context);
            },
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );
  }

  void _createBackup() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('جاري إنشاء نسخة احتياطية...'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _restoreBackup() {
    _showConfirmDialog(
      'استعادة البيانات',
      'هل أنت متأكد؟ سيتم استبدال البيانات الحالية',
      () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('جاري استعادة البيانات...'),
            backgroundColor: AppColors.warning,
          ),
        );
      },
    );
  }

  void _deleteOldData() {
    _showConfirmDialog(
      'حذف البيانات القديمة',
      'هل أنت متأكد من حذف جميع البيانات الأقدم من 6 أشهر؟',
      () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم حذف البيانات القديمة بنجاح'),
            backgroundColor: AppColors.error,
          ),
        );
      },
    );
  }

  void _changeAdminPassword() {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.password, color: AppColors.primary),
            SizedBox(width: 12),
            Text('تغيير كلمة مرور الأدمن'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: currentPasswordController,
                decoration: InputDecoration(
                  labelText: 'كلمة المرور الحالية',
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: newPasswordController,
                decoration: InputDecoration(
                  labelText: 'كلمة المرور الجديدة',
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: confirmPasswordController,
                decoration: InputDecoration(
                  labelText: 'تأكيد كلمة المرور',
                  prefixIcon: const Icon(Icons.lock_clock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.info.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.info.withOpacity(0.3)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'متطلبات كلمة المرور:',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.info,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '• على الأقل 8 أحرف\n• حرف كبير وحرف صغير\n• رقم واحد على الأقل',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.info,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              // التحقق من التطابق
              if (newPasswordController.text != confirmPasswordController.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('كلمات المرور غير متطابقة'),
                    backgroundColor: AppColors.error,
                  ),
                );
                return;
              }

              // التحقق من الطول
              if (newPasswordController.text.length < 8) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('كلمة المرور يجب أن تكون 8 أحرف على الأقل'),
                    backgroundColor: AppColors.error,
                  ),
                );
                return;
              }

              // محاكاة تغيير كلمة المرور
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم تغيير كلمة المرور بنجاح'),
                  backgroundColor: AppColors.success,
                  duration: Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('تغيير'),
          ),
        ],
      ),
    );
  }
}
