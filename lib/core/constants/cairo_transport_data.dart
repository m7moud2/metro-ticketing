import 'package:metro_ticketing/features/trip_planner/data/models/transport_model.dart';

class CairoTransportData {
  static const List<TransportLine> lines = [
    // Metro Line 1
    TransportLine(
      id: 'm1',
      name: 'الخط الأول (المرج - حلوان)',
      type: TransportType.metro,
      color: 0xFFD32F2F, // Red
      stations: [
        Station(id: 'm1_1', name: 'المرج الجديدة'),
        Station(id: 'm1_2', name: 'المرج'),
        Station(id: 'm1_3', name: 'عزبة النخل'),
        Station(id: 'm1_4', name: 'عين شمس'),
        Station(id: 'm1_5', name: 'المطرية'),
        Station(id: 'm1_6', name: 'حلمية الزيتون'),
        Station(id: 'm1_7', name: 'حدائق الزيتون'),
        Station(id: 'm1_8', name: 'سراي القبة'),
        Station(id: 'm1_9', name: 'حمامات القبة'),
        Station(id: 'm1_10', name: 'كوبرا القبة'),
        Station(id: 'm1_11', name: 'منشية الصدر'),
        Station(id: 'm1_12', name: 'الدمرداش'),
        Station(id: 'm1_13', name: 'غمرة'),
        Station(id: 'm1_14', name: 'الشهداء', interchangeLineId: 'm2'), // Interchange
        Station(id: 'm1_15', name: 'عرابي'),
        Station(id: 'm1_16', name: 'جمال عبد الناصر', interchangeLineId: 'm3'), // Interchange
        Station(id: 'm1_17', name: 'السادات', interchangeLineId: 'm2'), // Interchange
        Station(id: 'm1_18', name: 'سعد زغلول'),
        Station(id: 'm1_19', name: 'السيدة زينب'),
        Station(id: 'm1_20', name: 'الملك الصالح'),
        Station(id: 'm1_21', name: 'مار جرجس'),
        Station(id: 'm1_22', name: 'الزهراء'),
        Station(id: 'm1_23', name: 'دار السلام'),
        Station(id: 'm1_24', name: 'حدائق المعادي'),
        Station(id: 'm1_25', name: 'المعادي'),
        Station(id: 'm1_26', name: 'ثكنات المعادي'),
        Station(id: 'm1_27', name: 'طرة البلد'),
        Station(id: 'm1_28', name: 'كوتسيكا'),
        Station(id: 'm1_29', name: 'طرة الأسمنت'),
        Station(id: 'm1_30', name: 'المعصرة'),
        Station(id: 'm1_31', name: 'حدائق حلوان'),
        Station(id: 'm1_32', name: 'وادي حوف'),
        Station(id: 'm1_33', name: 'جامعة حلوان'),
        Station(id: 'm1_34', name: 'عين حلوان'),
        Station(id: 'm1_35', name: 'حلوان'),
      ],
    ),
    // Metro Line 2
    TransportLine(
      id: 'm2',
      name: 'الخط الثاني (شبرا - المنيب)',
      type: TransportType.metro,
      color: 0xFFFFA000, // Orange/Yellow
      stations: [
        Station(id: 'm2_1', name: 'شبرا الخيمة'),
        Station(id: 'm2_2', name: 'كلية الزراعة'),
        Station(id: 'm2_3', name: 'المظلات'),
        Station(id: 'm2_4', name: 'الخلفاوي'),
        Station(id: 'm2_5', name: 'سانت تريزا'),
        Station(id: 'm2_6', name: 'روض الفرج'),
        Station(id: 'm2_7', name: 'مسرة'),
        Station(id: 'm2_8', name: 'الشهداء', interchangeLineId: 'm1'),
        Station(id: 'm2_9', name: 'العتبة', interchangeLineId: 'm3'),
        Station(id: 'm2_10', name: 'محمد نجيب'),
        Station(id: 'm2_11', name: 'السادات', interchangeLineId: 'm1'),
        Station(id: 'm2_12', name: 'الأوبرا'),
        Station(id: 'm2_13', name: 'الدقي'),
        Station(id: 'm2_14', name: 'البحوث'),
        Station(id: 'm2_15', name: 'جامعة القاهرة'),
        Station(id: 'm2_16', name: 'فيصل'),
        Station(id: 'm2_17', name: 'الجيزة'),
        Station(id: 'm2_18', name: 'أم المصريين'),
        Station(id: 'm2_19', name: 'ساقية مكي'),
        Station(id: 'm2_20', name: 'المنيب'),
      ],
    ),
    // Metro Line 3
    TransportLine(
      id: 'm3',
      name: 'الخط الثالث (عدلي منصور - روض الفرج)',
      type: TransportType.metro,
      color: 0xFF388E3C, // Green
      stations: [
        Station(id: 'm3_1', name: 'عدلي منصور', interchangeLineId: 'lrt'), // Interchange with LRT (future)
        Station(id: 'm3_2', name: 'الهايكستب'),
        Station(id: 'm3_3', name: 'عمر بن الخطاب'),
        Station(id: 'm3_4', name: 'قباء'),
        Station(id: 'm3_5', name: 'هشام بركات'),
        Station(id: 'm3_6', name: 'النزهة'),
        Station(id: 'm3_7', name: 'نادي الشمس'),
        Station(id: 'm3_8', name: 'ألف مسكن'),
        Station(id: 'm3_9', name: 'هليوبوليس'),
        Station(id: 'm3_10', name: 'هارون'),
        Station(id: 'm3_11', name: 'الأهرام'),
        Station(id: 'm3_12', name: 'كلية البنات'),
        Station(id: 'm3_13', name: 'الإستاد', interchangeLineId: 'monorail_east'), // Monorail Interchange
        Station(id: 'm3_14', name: 'أرض المعارض'),
        Station(id: 'm3_15', name: 'العباسية'),
        Station(id: 'm3_16', name: 'عبده باشا'),
        Station(id: 'm3_17', name: 'الجيش'),
        Station(id: 'm3_18', name: 'باب الشعرية'),
        Station(id: 'm3_19', name: 'العتبة', interchangeLineId: 'm2'),
        Station(id: 'm3_20', name: 'جمال عبد الناصر', interchangeLineId: 'm1'),
        Station(id: 'm3_21', name: 'ماسبيرو'),
        Station(id: 'm3_22', name: 'صفاء حجازي'),
        Station(id: 'm3_23', name: 'الكيت كات'),
        // Branching happens here usually, but keeping it simple linear for now
        Station(id: 'm3_24', name: 'السودان'),
        Station(id: 'm3_25', name: 'إمبابة'),
        Station(id: 'm3_26', name: 'البوهي'),
        Station(id: 'm3_27', name: 'القومية العربية'),
        Station(id: 'm3_28', name: 'الطريق الدائري'),
        Station(id: 'm3_29', name: 'محور روض الفرج'),
      ],
    ),
    // Monorail East (New Capital)
    TransportLine(
      id: 'monorail_east',
      name: 'مونوريل العاصمة الإدارية',
      type: TransportType.monorail,
      color: 0xFF9C27B0, // Purple
      stations: [
        Station(id: 'me_1', name: 'الإستاد', interchangeLineId: 'm3'),
        Station(id: 'me_2', name: 'هشام بركات'),
        Station(id: 'me_3', name: 'نوري خطاب'),
        Station(id: 'me_4', name: 'الحي السابع'),
        Station(id: 'me_5', name: 'المنطقة الحرة'),
        Station(id: 'me_6', name: 'المشير طنطاوي'),
        Station(id: 'me_7', name: 'كايرو فيستيفال'),
        Station(id: 'me_8', name: 'الشويفات'),
        Station(id: 'me_9', name: 'المستشفى الجوي'),
        Station(id: 'me_10', name: 'النرجس'),
        Station(id: 'me_11', name: 'محمد نجيب'),
        Station(id: 'me_12', name: 'الجامعة الأمريكية'),
        Station(id: 'me_13', name: 'إعمار'),
        Station(id: 'me_14', name: 'النافورة'),
        Station(id: 'me_15', name: 'البروة'),
        Station(id: 'me_16', name: 'الدائري الأوسطي'),
        Station(id: 'me_17', name: 'محمد بن زايد'),
        Station(id: 'me_18', name: 'الدائري الإقليمي'),
        Station(id: 'me_19', name: 'فندق الماسة'),
        Station(id: 'me_20', name: 'حي الوزارات'),
        Station(id: 'me_21', name: 'العاصمة الإدارية'),
      ],
    ),
    // BRT (Ring Road) - Conceptual
    TransportLine(
      id: 'brt_1',
      name: 'الأتوبيس الترددي (الدائري)',
      type: TransportType.brt,
      color: 0xFF0288D1, // Light Blue
      stations: [
        Station(id: 'brt_1', name: 'محطة عدلي منصور', interchangeLineId: 'm3'),
        Station(id: 'brt_2', name: 'مؤسسة الزكاة'),
        Station(id: 'brt_3', name: 'المرج', interchangeLineId: 'm1'),
        Station(id: 'brt_4', name: 'مسطرد'),
        Station(id: 'brt_5', name: 'شبرا الخيمة', interchangeLineId: 'm2'),
        Station(id: 'brt_6', name: 'إمبابة'),
        Station(id: 'brt_7', name: 'محور 26 يوليو'),
        Station(id: 'brt_8', name: 'المريوطية'),
        Station(id: 'brt_9', name: 'المنيب', interchangeLineId: 'm2'),
        Station(id: 'brt_10', name: 'الأوتوستراد'),
        Station(id: 'brt_11', name: 'التجمع'),
        Station(id: 'brt_12', name: 'طريق السويس'),
      ],
    ),
  ];

  // Getter for all lines
  static List<TransportLine> get allLines => lines;
}
