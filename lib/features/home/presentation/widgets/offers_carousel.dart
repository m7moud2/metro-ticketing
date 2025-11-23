import 'dart:async';
import 'package:flutter/material.dart';
import 'package:metro_ticketing/core/theme/app_colors.dart';
import 'package:metro_ticketing/features/home/data/models/offer_data.dart';
import 'package:metro_ticketing/features/home/presentation/pages/offer_details_screen.dart';

class OffersCarousel extends StatefulWidget {
  const OffersCarousel({super.key});

  @override
  State<OffersCarousel> createState() => _OffersCarouselState();
}

class _OffersCarouselState extends State<OffersCarousel> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;
  Timer? _timer;

  final List<OfferData> _offers = [
    OfferData(
      id: '1',
      title: 'خصم 50% على الاشتراكات',
      description: 'على الاشتراك السنوي للطلاب وكبار السن',
      fullDescription: 'استمتع بخصم حصري يصل إلى 50% عند تجديد أو شراء اشتراك المترو السنوي. هذا العرض ساري لجميع الخطوط ويشمل الطلاب وكبار السن.',
      discount: '50%',
      color: const Color(0xFFFF6B6B),
      icon: Icons.local_offer,
      expiryDate: DateTime.now().add(const Duration(days: 15)),
      termsAndConditions: '1. العرض ساري حتى نفاذ الكمية.\n2. يجب تقديم بطاقة هوية سارية.\n3. لا يمكن دمج هذا العرض مع عروض أخرى.',
      code: 'METRO50',
    ),
    OfferData(
      id: '2',
      title: 'شحن 200 واحصل على 50',
      description: 'رصيد إضافي عند الشحن عبر التطبيق',
      fullDescription: 'اشحن محفظتك بمبلغ 200 جنيه مصري أو أكثر واحصل فوراً على رصيد إضافي بقيمة 50 جنيه. العرض متاح لجميع طرق الدفع الإلكتروني.',
      discount: '+50 ج.م',
      color: const Color(0xFF4ECDC4),
      icon: Icons.card_giftcard,
      expiryDate: DateTime.now().add(const Duration(days: 7)),
      termsAndConditions: '1. الحد الأقصى للمكافأة 50 جنيه.\n2. ساري مرة واحدة لكل مستخدم.\n3. الرصيد الإضافي صالح لمدة 30 يوم.',
      code: '',
    ),
    OfferData(
      id: '3',
      title: 'تذكرة مجانية',
      description: 'عند شراء 10 تذاكر دفعة واحدة',
      fullDescription: 'وفر أكثر مع باقات التذاكر! اشترِ حزمة من 10 تذاكر واحصل على تذكرة إضافية مجاناً. صالحة للاستخدام في أي وقت.',
      discount: '1 مجاناً',
      color: const Color(0xFFFFBE0B),
      icon: Icons.confirmation_number,
      expiryDate: DateTime.now().add(const Duration(days: 30)),
      termsAndConditions: '1. التذاكر صالحة لمدة 3 أشهر.\n2. يمكن استخدامها في جميع المحطات.\n3. غير قابلة للاسترداد.',
      code: 'FREE10',
    ),
    OfferData(
      id: '4',
      title: 'رحلات غير محدودة',
      description: 'اشتراك يومي بسعر خاص',
      fullDescription: 'تنقل بحرية طوال اليوم! احصل على تذكرة اليوم الواحد بسعر مخفض واستمتع برحلات غير محدودة على جميع خطوط المترو.',
      discount: '20 ج.م',
      color: const Color(0xFF9B59B6),
      icon: Icons.train,
      expiryDate: DateTime.now().add(const Duration(days: 2)),
      termsAndConditions: '1. صالحة حتى نهاية يوم التشغيل.\n2. للاستخدام الشخصي فقط.\n3. تشمل جميع المناطق.',
      code: 'DAYPASS',
    ),
    OfferData(
      id: '5',
      title: 'كاش باك 20%',
      description: 'عند الدفع بمحفظة فودافون كاش',
      fullDescription: 'ادفع ثمن تذاكرك أو اشتراكك باستخدام فودافون كاش واسترد 20% من قيمة المبلغ كرصيد في محفظتك.',
      discount: '20% كاش باك',
      color: const Color(0xFFE74C3C),
      icon: Icons.account_balance_wallet,
      expiryDate: DateTime.now().add(const Duration(days: 10)),
      termsAndConditions: '1. الحد الأقصى للكاش باك 100 جنيه.\n2. يتم إضافة الكاش باك خلال 24 ساعة.\n3. ساري لفترة محدودة.',
      code: 'VODA20',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
    _pageController.addListener(() {
      int next = _pageController.page!.round();
      if (_currentPage != next) {
        setState(() {
          _currentPage = next;
        });
      }
    });
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients) {
        int nextPage = _currentPage + 1;
        if (nextPage >= _offers.length) {
          nextPage = 0;
        }
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'العروض الحالية',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textMedium),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 180, // Increased height for better look
          child: PageView.builder(
            controller: _pageController,
            itemCount: _offers.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return _buildOfferCard(context, _offers[index]);
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _offers.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentPage == index ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? AppColors.primary
                    : Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOfferCard(BuildContext context, OfferData offer) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OfferDetailsScreen(offer: offer),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [offer.color, offer.color.withOpacity(0.8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: offer.color.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Decorative circles
            Positioned(
              right: -20,
              top: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: -10,
              bottom: -10,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'عرض خاص 🔥',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          offer.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          offer.description,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'التفاصيل >',
                            style: TextStyle(
                              color: offer.color,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(offer.icon, color: Colors.white, size: 32),
                        const SizedBox(height: 4),
                        Text(
                          offer.discount,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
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
}
