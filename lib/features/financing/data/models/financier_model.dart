import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';

/// تحويل ردّ السيرفر لـ [Financier] (الحقول snake_case حسب الاتفاق مع الباك اند).
abstract final class FinancierModel {
  static Financier fromJson(Map<String, dynamic> json) => Financier(
    id: json['id'].toString(),
    userId: (json['user_id'] ?? json['id']).toString(),
    segment: FinancierSegment.fromApi(json['segment'] as String?),
    name: json['name'] as String? ?? '',
    title: json['title'] as String? ?? '',
    avatarUrl: json['avatar'] as String?,
    adText: json['ad_text'] as String? ?? '',
    financingTypes: (json['financing_types'] as List<dynamic>? ?? const []).cast<String>(),
    phone: json['phone'] as String? ?? '',
    country: Country.fromCode(json['country'] as String?),
    cities: (json['cities'] as List<dynamic>? ?? const []).cast<String>(),
    postedAt: DateTime.tryParse(json['posted_at'] as String? ?? '')?.toLocal() ?? DateTime.now(),
    channel: FinancingChannel.fromApi(json['channel'] as String?),
    employer: json['employer'] as String?,
    companySizes: json['company_sizes'] as String?,
    licensedBy: json['licensed_by'] as String?,
    verified: json['verified'] as bool? ?? false,
  );
}
