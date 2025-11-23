import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';

class AddAdDialog extends StatefulWidget {
  final Function(Map<String, dynamic> adData) onAdd;

  const AddAdDialog({super.key, required this.onAdd});

  @override
  State<AddAdDialog> createState() => _AddAdDialogState();
}

class _AddAdDialogState extends State<AddAdDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _durationController = TextEditingController(text: '10');
  final _skipAfterController = TextEditingController(text: '5');
  
  String _selectedType = 'banner';
  String _selectedMediaType = 'image';
  bool _showToFreeUsersOnly = true;
  final String _mediaUrl = '';

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _durationController.dispose();
    _skipAfterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Row(
        children: [
          Icon(Icons.campaign, color: AppColors.primary),
          SizedBox(width: 12),
          Text('إضافة إعلان جديد'),
        ],
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // العنوان
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'عنوان الإعلان',
                  prefixIcon: const Icon(Icons.title),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى إدخال العنوان';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // الوصف
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: 'الوصف',
                  prefixIcon: const Icon(Icons.description),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                maxLines: 2,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى إدخال الوصف';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // نوع الوسائط
              const Text(
                'نوع الوسائط:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildMediaTypeChip('صورة', 'image', Icons.image),
                  _buildMediaTypeChip('فيديو', 'video', Icons.video_library),
                  _buildMediaTypeChip('بانر', 'banner', Icons.view_carousel),
                ],
              ),
              const SizedBox(height: 16),

              // نوع الإعلان
              DropdownButtonFormField<String>(
                value: _selectedType,
                decoration: InputDecoration(
                  labelText: 'نوع الإعلان',
                  prefixIcon: const Icon(Icons.category),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: const [
                  DropdownMenuItem(value: 'banner', child: Text('بانر')),
                  DropdownMenuItem(value: 'sponsored', child: Text('ممول')),
                  DropdownMenuItem(value: 'partner', child: Text('شريك')),
                  DropdownMenuItem(value: 'fullscreen', child: Text('ملء الشاشة')),
                ],
                onChanged: (value) {
                  setState(() => _selectedType = value!);
                },
              ),
              const SizedBox(height: 16),

              // مدة العرض
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _durationController,
                      decoration: InputDecoration(
                        labelText: 'مدة العرض (ثانية)',
                        prefixIcon: const Icon(Icons.timer),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'إدخال المدة';
                        }
                        final duration = int.tryParse(value);
                        if (duration == null || duration < 3) {
                          return 'الحد الأدنى 3 ثواني';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _skipAfterController,
                      decoration: InputDecoration(
                        labelText: 'التخطي بعد (ثانية)',
                        prefixIcon: const Icon(Icons.skip_next),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'إدخال المدة';
                        }
                        final skip = int.tryParse(value);
                        final duration = int.tryParse(_durationController.text);
                        if (skip == null || skip < 0) {
                          return 'قيمة غير صحيحة';
                        }
                        if (duration != null && skip > duration) {
                          return 'أكبر من مدة العرض';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // عرض للمستخدمين المجانيين فقط
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _showToFreeUsersOnly
                      ? AppColors.primary.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _showToFreeUsersOnly
                        ? AppColors.primary
                        : Colors.grey.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: _showToFreeUsersOnly,
                      onChanged: (value) {
                        setState(() => _showToFreeUsersOnly = value!);
                      },
                      activeColor: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'عرض للمستخدمين المجانيين فقط',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'المستخدمون المشتركون لن يروا هذا الإعلان',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.textMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // معلومات إضافية
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.info.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.info.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.info_outline, color: AppColors.info, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'معلومات الإعلان:',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.info,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '• النوع: ${_getMediaTypeName()}\n'
                      '• مدة العرض: ${_durationController.text} ثانية\n'
                      '• التخطي بعد: ${_skipAfterController.text} ثانية\n'
                      '• الجمهور: ${_showToFreeUsersOnly ? "المستخدمون المجانيون" : "جميع المستخدمين"}',
                      style: const TextStyle(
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
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        ElevatedButton(
          onPressed: _add,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.success,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: const Text('إضافة'),
        ),
      ],
    );
  }

  Widget _buildMediaTypeChip(String label, String value, IconData icon) {
    final isSelected = _selectedMediaType == value;
    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: isSelected ? Colors.white : AppColors.primary),
          const SizedBox(width: 4),
          Text(label),
        ],
      ),
      selected: isSelected,
      onSelected: (selected) => setState(() => _selectedMediaType = value),
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.textDark,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  String _getMediaTypeName() {
    switch (_selectedMediaType) {
      case 'image':
        return 'صورة';
      case 'video':
        return 'فيديو';
      case 'banner':
        return 'بانر';
      default:
        return _selectedMediaType;
    }
  }

  void _add() {
    if (_formKey.currentState!.validate()) {
      widget.onAdd({
        'title': _titleController.text,
        'description': _descriptionController.text,
        'type': _selectedType,
        'mediaType': _selectedMediaType,
        'duration': int.parse(_durationController.text),
        'skipAfter': int.parse(_skipAfterController.text),
        'showToFreeUsersOnly': _showToFreeUsersOnly,
        'mediaUrl': _mediaUrl,
      });
      Navigator.pop(context);
    }
  }
}
