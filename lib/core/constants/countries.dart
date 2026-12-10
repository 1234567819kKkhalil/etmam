/// دول الإطلاق: السعودية والكويت بس. العملة والعلم ومفتاح الاتصال وطول رقم الجوال بيمشوا مع الدولة.
enum Country {
  kuwait(code: 'KW', nameAr: 'الكويت', currencyCode: 'KWD', currencySymbol: 'د.ك', currencyNameAr: 'دينار كويتي', decimals: 3, flag: '🇰🇼', dialCode: '+965', phoneLength: 8, phoneHint: '5000 0000'),
  saudi(code: 'SA', nameAr: 'السعودية', currencyCode: 'SAR', currencySymbol: 'ر.س', currencyNameAr: 'ريال سعودي', decimals: 2, flag: '🇸🇦', dialCode: '+966', phoneLength: 9, phoneHint: '5X XXX XXXX');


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

  static Country fromCode(String? code) =>
      values.firstWhere((c) => c.code == code, orElse: () => Country.kuwait);
}
