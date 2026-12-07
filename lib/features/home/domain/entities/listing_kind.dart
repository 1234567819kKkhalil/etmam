/// أنواع الإعلانات (شيبس «كل المشاريع» وشيب النوع على الكرت).
enum ListingKind {
  sale('sale'),
  private('private'),
  rent('rent'),
  auction('auction'),
  financing('financing'),
  sold('sold'),
  agency('agency'),
  distributor('distributor'),
  products('products'),
  saudiFactory('saudi_factory');

  ListingKind(this.apiValue);

  final String apiValue;

  static ListingKind fromApi(String? value) =>
      values.firstWhere((kind) => kind.apiValue == value, orElse: () => ListingKind.sale);
}

/// مدة الإيجار («ريال سعودي / شهري»).
enum RentPeriod {
  monthly('monthly'),
  yearly('yearly');

  RentPeriod(this.apiValue);

  final String apiValue;

  static RentPeriod? fromApi(String? value) {
    for (final period in values) {
      if (period.apiValue == value) return period;
    }
    return null;
  }
}
