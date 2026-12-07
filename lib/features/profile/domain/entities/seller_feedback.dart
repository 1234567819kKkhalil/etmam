import 'package:equatable/equatable.dart';

/// وسوم «شو عجبك؟» بشيت التقييم (SP03).
enum RatingTag {
  politeDealing('polite_dealing'),
  fastReply('fast_reply'),
  accurateInfo('accurate_info'),
  punctual('punctual'),
  completePapers('complete_papers'),
  other('other');

  RatingTag(this.apiValue);

  final String apiValue;
}

/// أسباب الإبلاغ عن البائع (SP06).
enum ReportReason {
  wrongInfo('wrong_info'),
  prepayment('prepayment_before_viewing'),
  fraud('fraud_impersonation'),
  rudeBehavior('rude_behavior'),
  spam('duplicate_or_spam'),
  other('other');

  ReportReason(this.apiValue);

  final String apiValue;
}

/// SP03 · تقييم البائع.
class RateSellerParams extends Equatable {
  const RateSellerParams({
    required this.sellerId,
    required this.stars,
    this.tags = const {},
    this.comment = '',
    this.dealId,
  });

  final String sellerId;

  /// من 1 لـ 5.
  final int stars;
  final Set<RatingTag> tags;
  final String comment;
  final String? dealId;

  @override
  List<Object?> get props => [sellerId, stars, tags, comment, dealId];
}

/// SP06 · الإبلاغ عن البائع.
class ReportSellerParams extends Equatable {
  const ReportSellerParams({required this.sellerId, required this.reason, this.details = ''});

  final String sellerId;
  final ReportReason reason;
  final String details;

  @override
  List<Object?> get props => [sellerId, reason, details];
}
