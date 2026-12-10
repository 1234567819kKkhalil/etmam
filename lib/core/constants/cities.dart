import 'package:etmam/core/constants/countries.dart';

/// المدن الرئيسية لكل دولة. مؤقتاً ثابتة، ولاحقاً بتيجي من الـ API.
extension CountryCities on Country {
  List<String> get cities => switch (this) {
    Country.kuwait => const ['مدينة الكويت', 'حولي', 'الفروانية', 'الأحمدي', 'الجهراء', 'مبارك الكبير'],
    Country.saudi => const [
      'الرياض',
      'جدة',
      'مكة المكرمة',
      'المدينة المنورة',
      'الدمام',
      'الخبر',
      'الأحساء',
      'الطائف',
      'تبوك',
      'بريدة',
      'أبها',
      'حائل',
      'جازان',
      'نجران',
    ],
  };
}
