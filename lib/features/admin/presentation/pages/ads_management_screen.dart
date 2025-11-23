import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/features/admin/presentation/widgets/add_ad_dialog.dart';

class AdsManagementScreen extends StatefulWidget {
  const AdsManagementScreen({super.key});

  @override
  State<AdsManagementScreen> createState() => _AdsManagementScreenState();
}

class _AdsManagementScreenState extends State<AdsManagementScreen> {
  final List<Map<String, dynamic>> _ads = [
    {
      'id': '1',
      'title': 'عرض خاص - خصم 20%',
      'description': 'خصم على جميع الاشتراكات الشهرية',
      'type': 'banner',
      'status': 'active',
      'startDate': '2024-01-01',
      'endDate': '2024-12-31',
      'clicks': 1240,
      'impressions': 15000,
    },
    {
      'id': '2',
      'title': 'تطبيق التوصيل السريع',
      'description': 'احصل على توصيل مجاني للطلب الأول',
      'type': 'sponsored',
      'status': 'active',
      'startDate': '2024-02-15',
      'endDate': '2024-06-30',
      'clicks': 856,
      'impressions': 8500,
    },
    {
      'id': '3',
      'title': 'مطعم البرجر الشهير',
      'description': 'وجبة مجانية مع كل تذكرة',
      'type': 'partner',
      'status': 'inactive',
      'startDate': '2024-03-01',
      'endDate': '2024-03-31',
      'clicks': 432,
      'impressions': 5200,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildStatsCards(),
          Expanded(
            child: _buildAdsList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddAdDialog,
        icon: const Icon(Icons.add),
        label: const Text('إضافة إعلان'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF11998e), Color(0xFF38ef7d)],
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
              child: const Icon(Icons.campaign, color: Colors.white, size: 32),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'إدارة الإعلانات',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'إدارة الإعلانات والحملات التسويقية',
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

  Widget _buildStatsCards() {
    final activeAds = _ads.where((ad) => ad['status'] == 'active').length;
    final totalClicks = _ads.fold<int>(0, (sum, ad) => sum + (ad['clicks'] as int));
    final totalImpressions = _ads.fold<int>(0, (sum, ad) => sum + (ad['impressions'] as int));
    final ctr = totalImpressions > 0 ? (totalClicks / totalImpressions * 100).toStringAsFixed(1) : '0';

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'إعلانات نشطة',
              activeAds.toString(),
              Icons.campaign,
              Colors.green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'النقرات',
              totalClicks.toString(),
              Icons.mouse,
              Colors.blue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'CTR',
              '$ctr%',
              Icons.trending_up,
              Colors.purple,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textMedium,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAdsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _ads.length,
      itemBuilder: (context, index) {
        return _buildAdCard(_ads[index]);
      },
    );
  }

  Widget _buildAdCard(Map<String, dynamic> ad) {
    final isActive = ad['status'] == 'active';
    final ctr = ad['impressions'] > 0
        ? (ad['clicks'] / ad['impressions'] * 100).toStringAsFixed(1)
        : '0';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        children: [
          ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _getAdTypeColor(ad['type']).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getAdTypeIcon(ad['type']),
                color: _getAdTypeColor(ad['type']),
                size: 28,
              ),
            ),
            title: Text(
              ad['title'],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(ad['description']),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.success.withOpacity(0.1)
                            : AppColors.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isActive ? 'نشط' : 'غير نشط',
                        style: TextStyle(
                          fontSize: 12,
                          color: isActive ? AppColors.success : AppColors.error,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      _getAdTypeLabel(ad['type']),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMedium,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            trailing: PopupMenuButton(
              icon: const Icon(Icons.more_vert),
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: 20),
                      SizedBox(width: 12),
                      Text('تعديل'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'toggle',
                  child: Row(
                    children: [
                      Icon(isActive ? Icons.pause : Icons.play_arrow, size: 20),
                      const SizedBox(width: 12),
                      Text(isActive ? 'إيقاف' : 'تفعيل'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, size: 20, color: AppColors.error),
                      SizedBox(width: 12),
                      Text('حذف', style: TextStyle(color: AppColors.error)),
                    ],
                  ),
                ),
              ],
              onSelected: (value) => _handleAdAction(value.toString(), ad),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetric('النقرات', ad['clicks'].toString(), Icons.mouse),
                _buildMetric('المشاهدات', ad['impressions'].toString(), Icons.visibility),
                _buildMetric('CTR', '$ctr%', Icons.trending_up),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textMedium,
          ),
        ),
      ],
    );
  }

  Color _getAdTypeColor(String type) {
    switch (type) {
      case 'banner':
        return Colors.orange;
      case 'sponsored':
        return Colors.blue;
      case 'partner':
        return Colors.purple;
      default:
        return AppColors.primary;
    }
  }

  IconData _getAdTypeIcon(String type) {
    switch (type) {
      case 'banner':
        return Icons.view_carousel;
      case 'sponsored':
        return Icons.stars;
      case 'partner':
        return Icons.handshake;
      default:
        return Icons.campaign;
    }
  }

  String _getAdTypeLabel(String type) {
    switch (type) {
      case 'banner':
        return 'بانر';
      case 'sponsored':
        return 'ممول';
      case 'partner':
        return 'شريك';
      default:
        return type;
    }
  }

  void _handleAdAction(String action, Map<String, dynamic> ad) {
    switch (action) {
      case 'edit':
        _showEditAdDialog(ad);
        break;
      case 'toggle':
        _toggleAdStatus(ad);
        break;
      case 'delete':
        _deleteAd(ad);
        break;
    }
  }

  void _showAddAdDialog() {
    showDialog(
      context: context,
      builder: (context) => AddAdDialog(
        onAdd: (adData) {
          setState(() {
            _ads.add({
              'id': 'AD-${_ads.length + 1}',
              'title': adData['title'],
              'description': adData['description'],
              'type': adData['type'],
              'mediaType': adData['mediaType'],
              'duration': adData['duration'],
              'skipAfter': adData['skipAfter'],
              'showToFreeUsersOnly': adData['showToFreeUsersOnly'],
              'mediaUrl': adData['mediaUrl'],
              'status': 'active',
              'startDate': DateTime.now().toString().substring(0, 10),
              'endDate': DateTime.now().add(const Duration(days: 30)).toString().substring(0, 10),
              'clicks': 0,
              'impressions': 0,
            });
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'تم إضافة الإعلان بنجاح\n'
                'النوع: ${adData['mediaType']} - المدة: ${adData['duration']}ث - '
                'الجمهور: ${adData['showToFreeUsersOnly'] ? "مجاني" : "الكل"}'
              ),
              backgroundColor: AppColors.success,
              duration: const Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  void _showEditAdDialog(Map<String, dynamic> ad) {
    showDialog(
      context: context,
      builder: (context) => AddAdDialog(
        onAdd: (adData) {
          setState(() {
            ad['title'] = adData['title'];
            ad['description'] = adData['description'];
            ad['type'] = adData['type'];
            ad['mediaType'] = adData['mediaType'];
            ad['duration'] = adData['duration'];
            ad['skipAfter'] = adData['skipAfter'];
            ad['showToFreeUsersOnly'] = adData['showToFreeUsersOnly'];
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم تحديث الإعلان بنجاح'),
              backgroundColor: AppColors.success,
            ),
          );
        },
      ),
    );
  }

  void _toggleAdStatus(Map<String, dynamic> ad) {
    setState(() {
      ad['status'] = ad['status'] == 'active' ? 'inactive' : 'active';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم ${ad['status'] == 'active' ? 'تفعيل' : 'إيقاف'} الإعلان'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _deleteAd(Map<String, dynamic> ad) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف إعلان "${ad['title']}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _ads.removeWhere((a) => a['id'] == ad['id']);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم حذف الإعلان بنجاح'),
                  backgroundColor: AppColors.error,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}
