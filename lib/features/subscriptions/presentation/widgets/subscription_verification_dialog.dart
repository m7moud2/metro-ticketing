import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/features/subscriptions/data/models/subscription_model.dart';

class SubscriptionVerificationDialog extends StatefulWidget {
  final SubscriptionPlan plan;

  const SubscriptionVerificationDialog({super.key, required this.plan});

  @override
  State<SubscriptionVerificationDialog> createState() => _SubscriptionVerificationDialogState();
}

class _SubscriptionVerificationDialogState extends State<SubscriptionVerificationDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nationalIdController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _disabilityCardController = TextEditingController();
  final _birthDateController = TextEditingController();

  @override
  void dispose() {
    _nationalIdController.dispose();
    _studentIdController.dispose();
    _disabilityCardController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getIconForType(widget.plan.type),
                        color: AppColors.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'التحقق من الاشتراك',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.plan.nameAr,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF757575),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.info.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.info.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: AppColors.info, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _getVerificationMessage(widget.plan.type),
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF424242),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                ..._buildVerificationFields(),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('إلغاء'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _verify,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('تأكيد والمتابعة'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildVerificationFields() {
    switch (widget.plan.type) {
      case SubscriptionType.student:
        return [
          TextFormField(
            controller: _studentIdController,
            decoration: const InputDecoration(
              labelText: 'رقم البطاقة الطلابية',
              hintText: 'أدخل رقم البطاقة الطلابية',
              prefixIcon: Icon(Icons.school),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال رقم البطاقة الطلابية';
              }
              if (value.length < 8) {
                return 'رقم البطاقة غير صحيح';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _nationalIdController,
            decoration: const InputDecoration(
              labelText: 'الرقم القومي',
              hintText: 'أدخل الرقم القومي',
              prefixIcon: Icon(Icons.badge),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(14),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال الرقم القومي';
              }
              if (value.length != 14) {
                return 'الرقم القومي يجب أن يكون 14 رقم';
              }
              return null;
            },
          ),
        ];

      case SubscriptionType.senior:
        return [
          TextFormField(
            controller: _nationalIdController,
            decoration: const InputDecoration(
              labelText: 'الرقم القومي',
              hintText: 'أدخل الرقم القومي',
              prefixIcon: Icon(Icons.badge),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(14),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال الرقم القومي';
              }
              if (value.length != 14) {
                return 'الرقم القومي يجب أن يكون 14 رقم';
              }
              // Check age from national ID (simplified)
              final year = int.tryParse(value.substring(1, 3));
              if (year == null) {
                return 'رقم قومي غير صحيح';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _birthDateController,
            decoration: const InputDecoration(
              labelText: 'تاريخ الميلاد',
              hintText: 'DD/MM/YYYY',
              prefixIcon: Icon(Icons.calendar_today),
            ),
            readOnly: true,
            onTap: () async {
              final date = await showDatePicker(
                context: context,
                initialDate: DateTime(1960),
                firstDate: DateTime(1900),
                lastDate: DateTime.now().subtract(const Duration(days: 365 * 60)),
              );
              if (date != null) {
                _birthDateController.text =
                    '${date.day}/${date.month}/${date.year}';
              }
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى اختيار تاريخ الميلاد';
              }
              return null;
            },
          ),
        ];

      case SubscriptionType.disability:
        return [
          TextFormField(
            controller: _disabilityCardController,
            decoration: const InputDecoration(
              labelText: 'رقم بطاقة ذوي الهمم',
              hintText: 'أدخل رقم البطاقة',
              prefixIcon: Icon(Icons.accessible),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال رقم بطاقة ذوي الهمم';
              }
              if (value.length < 8) {
                return 'رقم البطاقة غير صحيح';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _nationalIdController,
            decoration: const InputDecoration(
              labelText: 'الرقم القومي',
              hintText: 'أدخل الرقم القومي',
              prefixIcon: Icon(Icons.badge),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(14),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال الرقم القومي';
              }
              if (value.length != 14) {
                return 'الرقم القومي يجب أن يكون 14 رقم';
              }
              return null;
            },
          ),
        ];

      default:
        return [
          TextFormField(
            controller: _nationalIdController,
            decoration: const InputDecoration(
              labelText: 'الرقم القومي',
              hintText: 'أدخل الرقم القومي',
              prefixIcon: Icon(Icons.badge),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(14),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال الرقم القومي';
              }
              if (value.length != 14) {
                return 'الرقم القومي يجب أن يكون 14 رقم';
              }
              return null;
            },
          ),
        ];
    }
  }

  String _getVerificationMessage(SubscriptionType type) {
    switch (type) {
      case SubscriptionType.student:
        return 'يرجى إدخال بيانات البطاقة الطلابية للتحقق من أهليتك للاشتراك الطلابي';
      case SubscriptionType.senior:
        return 'يرجى إدخال بياناتك للتحقق من أنك من كبار السن (60 سنة فأكثر)';
      case SubscriptionType.disability:
        return 'يرجى إدخال بيانات بطاقة ذوي الهمم للتحقق من أهليتك للاشتراك';
      default:
        return 'يرجى إدخال بياناتك للتحقق من الهوية';
    }
  }

  IconData _getIconForType(SubscriptionType type) {
    switch (type) {
      case SubscriptionType.student:
        return Icons.school;
      case SubscriptionType.senior:
        return Icons.elderly;
      case SubscriptionType.disability:
        return Icons.accessible;
      default:
        return Icons.card_membership;
    }
  }

  void _verify() {
    if (_formKey.currentState!.validate()) {
      // Return verification data
      Navigator.pop(context, {
        'verified': true,
        'nationalId': _nationalIdController.text,
        'studentId': _studentIdController.text,
        'disabilityCard': _disabilityCardController.text,
        'birthDate': _birthDateController.text,
      });
    }
  }
}
