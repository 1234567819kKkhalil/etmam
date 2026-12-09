/// تبويبات «الوكالات والتوزيع» (VD01 / VD02 / VD03).
enum TradeSegment {
  agencies('agencies'),
  distributors('distributors'),
  products('products');

  TradeSegment(this.apiValue);

  final String apiValue;

  static TradeSegment fromApi(String? value) =>
      values.firstWhere((segment) => segment.apiValue == value, orElse: () => TradeSegment.agencies);
}
