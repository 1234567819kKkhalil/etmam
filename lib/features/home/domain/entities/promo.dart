import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';

/// نوع البانر بيحدد لونه وأيقونته ووين بيودّي (بنفسجي للسوم والإعلانات، برتقالي للتمويل).
enum PromoKind {
  auction('auction'),
  financing('financing'),
  listing('listing'),

  /// عقارات بلد المستخدم ← الإيجارات.
  realEstate('real_estate'),

  /// سيارات ولوحات بلد المستخدم ← قسم السيارات بالبيع والتقبيل.
  cars('cars');

  PromoKind(this.apiValue);

  final String apiValue;

  static PromoKind fromApi(String? value) =>
      values.firstWhere((kind) => kind.apiValue == value, orElse: () => PromoKind.listing);
}

/// خلفية البانر الإعلاني: صورة أو فيديو (بيشتغل صامت وبيعيد لحاله).
enum PromoMediaType {
  image('image'),
  video('video');

  PromoMediaType(this.apiValue);

  final String apiValue;

  static PromoMediaType fromApi(String? value) =>
      values.firstWhere((type) => type.apiValue == value, orElse: () => PromoMediaType.image);
}

/// بانر إعلاني لإتمام بكاروسيل الرئيسية (بييجي من السيرفر عشان الإدارة تغيّره):
/// صورة أو فيديو، وفوقها النص وزر. البانرات بتنعرض حسب جنسية المستخدم
/// (سعودي ← عقارات وسيارات السعودية، كويتي ← الكويت).
class Promo extends Equatable {
  const Promo({
    required this.id,
    required this.kind,
    required this.tag,
    required this.headline,
    required this.body,
    required this.cta,
    this.mediaUrl,
    this.mediaType = PromoMediaType.image,
    this.posterUrl,
    this.country,
  });

  final String id;
  final PromoKind kind;
  final String tag;
  final String headline;
  final String body;
  final String cta;

  /// الصورة أو الفيديو ورا النص. null = التدرّج اللوني بس.
  final String? mediaUrl;
  final PromoMediaType mediaType;

  /// صورة الفيديو لحد ما يحمّل (أو إذا فشل).
  final String? posterUrl;

  /// البلد اللي البانر عنه (لجنسية المستخدم). null = لكل البلدان.
  final Country? country;

  @override
  List<Object?> get props => [id, kind, tag, headline, body, cta, mediaUrl, mediaType, posterUrl, country];
}
