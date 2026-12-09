/// دول الإطلاق. العملة والعلم ومفتاح الاتصال وطول رقم الجوال بيمشوا مع الدولة.
enum Country {
  kuwait(
    code: 'KW',
    nameAr: 'الكويت',
    currencyCode: 'KWD',
    currencySymbol: 'د.ك',
    currencyNameAr: 'دينار كويتي',
    decimals: 3,
    flag: '🇰🇼',
    dialCode: '+965',
    phoneLength: 8,
    phoneHint: '5000 0000',
  ),
  saudi(
    code: 'SA',
    nameAr: 'السعودية',
    currencyCode: 'SAR',
    currencySymbol: 'ر.س',
    currencyNameAr: 'ريال سعودي',
    decimals: 2,
    flag: '🇸🇦',
    dialCode: '+966',
    phoneLength: 9,
    phoneHint: '5X XXX XXXX',
  ),
  uae(
    code: 'AE',
    nameAr: 'الإمارات',
    currencyCode: 'AED',
    currencySymbol: 'د.إ',
    currencyNameAr: 'درهم إماراتي',
    decimals: 2,
    flag: '🇦🇪',
    dialCode: '+971',
    phoneLength: 9,
    phoneHint: '5X XXX XXXX',
  ),
  qatar(
    code: 'QA',
    nameAr: 'قطر',
    currencyCode: 'QAR',
    currencySymbol: 'ر.ق',
    currencyNameAr: 'ريال قطري',
    decimals: 2,
    flag: '🇶🇦',
    dialCode: '+974',
    phoneLength: 8,
    phoneHint: '3000 0000',
  ),
  bahrain(
    code: 'BH',
    nameAr: 'البحرين',
    currencyCode: 'BHD',
    currencySymbol: 'د.ب',
    currencyNameAr: 'دينار بحريني',
    decimals: 3,
    flag: '🇧🇭',
    dialCode: '+973',
    phoneLength: 8,
    phoneHint: '3600 0000',
  ),
  oman(
    code: 'OM',
    nameAr: 'عُمان',
    currencyCode: 'OMR',
    currencySymbol: 'ر.ع',
    currencyNameAr: 'ريال عُماني',
    decimals: 3,
    flag: '🇴🇲',
    dialCode: '+968',
    phoneLength: 8,
    phoneHint: '9000 0000',
  );

  Country({
    required this.code,
    required this.nameAr,
    required this.currencyCode,
    required this.currencySymbol,
    required this.currencyNameAr,
    required this.decimals,
    required this.flag,
    required this.dialCode,
    required this.phoneLength,
    required this.phoneHint,
  });

  final String code;
  final String nameAr;
  final String currencyCode;
  final String currencySymbol;

  /// اسم العملة تحت السعر بكروت الإعلانات («ريال سعودي»).
  final String currencyNameAr;
  final int decimals;
  final String flag;
  final String dialCode;

  /// عدد أرقام الجوال بدون مفتاح الدولة.
  final int phoneLength;
  final String phoneHint;

  static Country fromCode(String? code) => values.firstWhere((c) => c.code == code, orElse: () => Country.kuwait);
}
