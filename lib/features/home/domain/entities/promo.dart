import 'package:equatable/equatable.dart';

/// نوع البانر بيحدد لونه وأيقونته (بنفسجي للسوم والإعلانات، برتقالي للتمويل).
enum PromoKind {
  auction('auction'),
  financing('financing'),
  listing('listing');

  PromoKind(this.apiValue);

  final String apiValue;

  static PromoKind fromApi(String? value) =>
      values.firstWhere((kind) => kind.apiValue == value, orElse: () => PromoKind.listing);
}

/// بانر من كاروسيل الرئيسية (بييجي من السيرفر عشان الإدارة تغيّره).
class Promo extends Equatable {
  const Promo({
    required this.id,
    required this.kind,
    required this.tag,
    required this.headline,
    required this.body,
    required this.cta,
  });

  final String id;
  final PromoKind kind;
  final String tag;
  final String headline;
  final String body;
  final String cta;

  @override
  List<Object?> get props => [id, kind, tag, headline, body, cta];
}
