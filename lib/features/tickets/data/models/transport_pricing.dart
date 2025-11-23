enum TransportType {
  metro('مترو', 'Metro'),
  monorail('مونوريل', 'Monorail'),
  brt('أتوبيس ترددي', 'BRT');

  final String arabicName;
  final String englishName;

  const TransportType(this.arabicName, this.englishName);
}

class TransportPricing {
  static double getBasePrice(TransportType type) {
    switch (type) {
      case TransportType.metro:
        return 5.0;
      case TransportType.monorail:
        return 10.0;
      case TransportType.brt:
        return 3.0;
    }
  }

  static double calculatePrice(TransportType type, int stationCount, bool isStudent) {
    double basePrice = getBasePrice(type);
    
    // حساب السعر بناءً على عدد المحطات
    double price = basePrice;
    if (stationCount > 9) {
      price = basePrice * 2; // أكثر من 9 محطات
    } else if (stationCount > 16) {
      price = basePrice * 3; // أكثر من 16 محطة
    }
    
    // خصم الطلاب 50%
    if (isStudent) {
      price = price * 0.5;
    }
    
    return price;
  }
}
