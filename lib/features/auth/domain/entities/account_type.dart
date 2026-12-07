/// أنواع الحسابات بشاشة «اختر نوع حسابك» (بنفس الترتيب).
enum AccountType {
  sellerBuyer('seller_buyer'),
  financier('financier'),
  visitor('visitor'),

  /// «الوكلاء والموزعين والمنتجات»: بعد الاختيار بيحدد نوعه بـ [BusinessKind].
  business('business'),
  saudiFactory('saudi_factory');

  AccountType(this.apiValue);

  final String apiValue;

  /// الزائر ما بيسجّل، بيدخل يتصفّح على طول.
  bool get needsRegistration => this != visitor;

  /// الحسابات التجارية إلها مسار خطوات + رمز تحقق.
  bool get isBusiness => this == business || this == saudiFactory;

  static AccountType fromApi(String? value) =>
      values.firstWhere((type) => type.apiValue == value, orElse: () => sellerBuyer);
}

/// نوع الحساب التجاري. كل نوع إله خطواته بفيجما.
enum BusinessKind {
  agency('agency'),
  distributor('distributor'),
  products('products'),
  factory('factory');

  BusinessKind(this.apiValue);

  final String apiValue;

  static BusinessKind fromApi(String? value) =>
      values.firstWhere((kind) => kind.apiValue == value, orElse: () => agency);
}
